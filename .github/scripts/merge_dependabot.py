import json
import os
import re
import subprocess

BOT = "dependabot[bot]"
BOT_ID = 49699333
WORKFLOW = ".github/workflows/pr-build.yml"
REQUIRED_CHECKS = {
    "detect-targets",
    "check-requirements",
    "run-tests (unit)",
    "run-tests (widget)",
    "run-tests (golden)",
}
PUB_BUILDS = {
    "build-linux (x64)",
    "build-windows (release)",
    "build-android-auto",
    "build-android-automotive",
    "build-android-wear",
    "build-ios",
    "build-macos",
}


def api(path, *args):
    output = subprocess.check_output(
        ["gh", "api", f"repos/{os.environ['GITHUB_REPOSITORY']}/{path}", *args]
    )
    return json.loads(output)


def is_dependabot(account):
    return bool(account) and (
        account.get("id") == BOT_ID
        and account.get("type") == "Bot"
        and account.get("login") == BOT
    )


def signed_by_github(sha):
    owner, name = os.environ["GITHUB_REPOSITORY"].split("/")
    query = """
    query($owner: String!, $name: String!, $sha: GitObjectID!) {
      repository(owner: $owner, name: $name) {
        object(oid: $sha) {
          ... on Commit {
            signature { isValid wasSignedByGitHub signer { databaseId } }
          }
        }
      }
    }
    """
    output = subprocess.check_output([
        "gh", "api", "graphql", "-f", f"query={query}",
        "-f", f"owner={owner}", "-f", f"name={name}", "-f", f"sha={sha}",
    ])
    signature = json.loads(output)["data"]["repository"]["object"]["signature"]
    return bool(signature) and (
        signature["isValid"] is True
        and signature["wasSignedByGitHub"] is True
        and (signature["signer"] or {}).get("databaseId") == 19864447
    )


def eligible(commit):
    if not is_dependabot(commit.get("author")) or len(commit["parents"]) != 1:
        return False

    details = commit["commit"]
    if details["verification"]["verified"] is not True:
        return False

    message = details["message"]
    version = r"v?(\d+)(?:\.\d+){0,2}(?:\+[\w.-]+)?"
    versions = re.fullmatch(
        rf"Bump \S+ from {version} to {version}(?: in .+)?",
        message.partition("\n")[0],
    )
    if not versions or versions[1] != versions[2]:
        return False

    metadata = message.split("\n---\nupdated-dependencies:\n")
    if len(metadata) != 2:
        return False

    block, end, _ = metadata[1].partition("\n...\n")
    if not end:
        return False
    entries = re.findall(r"^- dependency-name: .+$", block, re.MULTILINE)
    updates = re.findall(r"^  update-type: (.*)$", block, re.MULTILINE)
    return len(entries) == 1 and updates in (
        ["version-update:semver-patch"],
        ["version-update:semver-minor"],
    )


def main(run):
    repo_id = int(os.environ["GITHUB_REPOSITORY_ID"])
    if (
        run["event"] != "pull_request"
        or run["conclusion"] != "success"
        or run["path"] != WORKFLOW
        or run["run_attempt"] != 1
        or not is_dependabot(run.get("actor"))
        or not is_dependabot(run.get("triggering_actor"))
        or run["head_repository"]["id"] != repo_id
        or len(run["pull_requests"]) != 1
    ):
        return

    workflow = api("actions/workflows/pr-build.yml")
    if workflow["id"] != run["workflow_id"] or workflow["path"] != WORKFLOW:
        return

    linked = run["pull_requests"][0]
    number = linked["number"]
    path = f"pulls/{number}"
    pr = api(path)
    sha = run["head_sha"]
    if (
        not is_dependabot(pr["user"])
        or pr["id"] != linked["id"]
        or pr["state"] != "open"
        or pr["draft"]
        or pr["base"]["ref"] != "master"
        or linked["base"]["ref"] != "master"
        or pr["base"]["repo"]["id"] != repo_id
        or pr["head"]["repo"]["id"] != repo_id
        or pr["head"]["ref"] != run["head_branch"]
        or linked["head"]["sha"] != sha
        or not pr["head"]["ref"].startswith(("dependabot/pub/", "dependabot/github_actions/"))
        or pr["head"]["sha"] != sha
        or pr["commits"] != 1
    ):
        return

    commits = api(f"{path}/commits")
    if (
        len(commits) != 1
        or commits[0]["sha"] != sha
        or not eligible(commits[0])
        or not signed_by_github(sha)
    ):
        print("Update requires manual review")
        return

    result = api(f"actions/runs/{run['id']}/attempts/1/jobs?per_page=100")
    passed = {
        job["name"] for job in result["jobs"]
        if job["conclusion"] == "success" and job["head_sha"] == sha
        and job["run_id"] == run["id"] and job["run_attempt"] == 1
    }
    required = REQUIRED_CHECKS
    if run["head_branch"].startswith("dependabot/pub/"):
        required = required | PUB_BUILDS
    missing = required - passed
    if missing:
        print("Missing successful checks:", sorted(missing))
        return

    title = commits[0]["commit"]["message"].splitlines()[0]
    response = api(
        f"{path}/merge", "--method", "PUT",
        "-f", "merge_method=squash", "-f", f"sha={sha}",
        "-f", f"commit_title=[skip ci] {title} (#{number})",
    )
    if not response["merged"]:
        raise RuntimeError(response["message"])
    print("Merged", response["sha"])


if __name__ == "__main__":
    with open(os.environ["GITHUB_EVENT_PATH"]) as event:
        main(json.load(event)["workflow_run"])
