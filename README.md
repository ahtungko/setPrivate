# GitHub Bulk Repository Privacy Script

This project contains a simple shell script (`private.sh`) to bulk-update your GitHub repositories to private. It uses the [GitHub CLI](https://cli.github.com) to find repositories based on specific criteria and change their visibility.

> [!CAUTION]
> **DANGER: THIS IS A DESTRUCTIVE ACTION**
>
> Changing a repository from public to private is irreversible. If your repository has any public forks, they will be detached and become a separate standalone repository. This script includes a final confirmation step, but please **use it with extreme caution.**

## Prerequisites

Before you begin, ensure you have the following installed and configured:

1.  **[GitHub CLI](https://cli.github.com)**: This tool is required to interact with the GitHub API.
2.  **Authentication**: You must be authenticated with the GitHub CLI. Run the following command and follow the prompts, making sure to grant the **`repo` scope**.
    ```sh
    gh auth login
    ```
3.  **Git Bash**: This script is a `bash` script. On Windows, you must run it using **Git Bash** (which is included with [Git for Windows](https://git-scm.com/download/win)).

## How to Use

1.  Clone or download this project to your local machine.
2.  Open your terminal. (On Windows, **make sure you are in a Git Bash terminal**).
3.  Navigate to the project directory:
    ```sh
    cd /path/to/your-project-folder
    ```
4.  Run the script:
    ```sh
    bash private.sh
    ```
    *(You can also use `./private.sh`, but `bash private.sh` is more reliable on Windows).*

5.  The script will connect to GitHub and fetch your repositories.
6.  It will display a list of all repositories that match the criteria.
7.  You will be asked for a final **"yes/no"** confirmation before any changes are made.

## Script Logic

This script is designed to be very specific. It will **ONLY** set a repository to `private` if it meets **ALL** of the following criteria:

* It is currently **public**.
* It is **NOT a fork** (i.e., it's an original repository you created).
* It has **zero forks** (i.e., no other user has forked it).

Any repositories that are already private, are forks, or have been forked by others will be ignored.

## Troubleshooting

### Error: `bash: The term 'bash' is not recognized...`

* **Cause:** You are running the script in a PowerShell or standard Command Prompt (CMD) terminal in Windows.
* **Solution:** This script must be run in `bash`. In VS Code, click the dropdown arrow next to the `+` icon in the terminal panel and select **`Git Bash`**. If `Git Bash` is not in the list, you must [install Git for Windows](https://git-scm.com/download/win).

---

*This is a utility script. Use it at your own risk. Always double-check the list of repositories before confirming the action.*