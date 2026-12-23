{
  den.aspects.claude-code = {
    homeManager = {inputs', ...}: {
      programs.claude-code = {
        enable = true;
        package = inputs'.llm-agents.packages.claude-code;
        # Written to ~/.claude/CLAUDE.md, so it applies in every project.
        context = ''
          # One jj workspace per session

          Several sessions often work on the same repo at once. In a shared folder
          they edit the same working-copy change, and their work gets mixed up.

          In any repo with a `.jj/` directory, before the first edit of a session:

          1. If you are already in a workspace made for this task, stay there.
          2. Otherwise create one beside the repo, never inside it:
             `jj workspace add ../<repo>-<task> --name <task> -r 'trunk()'`
          3. Make every edit, build and jj command there, not in the main folder.

          Reading and answering questions need no workspace. Work in the main folder
          only when the user asks for that.

          - The new folder is outside the sandbox's writable paths. If creating it or
            writing to it is blocked, ask for permission; don't fall back to the main
            folder.
          - Ignored files, such as `.env` or `node_modules`, are not copied. Say so if
            the work needs them.
          - When done, tell the user the workspace path and the change's title and ID.
            Anything they run in the main folder won't include the work yet.
          - If the user must run a command to activate or try the work, put the full
            command, with the workspace path, alone in the last code block of the
            message, so `/copy` can grab it. For example:
            `nh home switch ~/<repo>-<task>`
          - Remove a workspace only when the user agrees, and only one you created:
            check it for ignored files worth keeping, run `jj workspace forget <task>`,
            then delete the folder.

          # Names

          My colleague's name is Kauland. Voice input often mishears it as "Colin" or
          "Colland"; read those as Kauland, and always spell it that way.
        '';
      };
    };
  };
}
