# Manga Downloader — Development Guidelines

## 1. Project philosophy

- Preserve the original Manga Downloader project and its functionality.
- Prioritize reliability, correctness, data integrity, and upstream compatibility.
- Prefer simple, maintainable solutions over unnecessary architectural complexity.
- Do not introduce changes without a concrete technical justification.

## 2. Upstream compatibility

- Keep `master` synchronized with the original upstream repository.
- Never commit custom functionality directly to `master`.
- Minimize modifications to original source files.
- Keep upstream bug fixes independent of custom functionality.
- Ensure upstream bug fixes remain suitable for submission as pull requests.
- Preserve existing public interfaces and behavior unless a confirmed bug requires otherwise.
- Do not introduce breaking changes without explicit approval.

## 3. Bug fixes

- Analyze the existing implementation before making changes.
- Verify that the reported problem actually exists.
- Distinguish confirmed bugs from potential issues and subjective preferences.
- Fix the root cause rather than masking symptoms.
- Make the smallest reasonable change necessary to resolve the problem.
- Do not perform unrelated refactoring or formatting.
- Do not fix unrelated issues without explicit approval.
- Report newly discovered issues separately.
- Add regression tests for confirmed bugs whenever technically possible.

## 4. Custom functionality

- Implement custom functionality in separate modules whenever possible.
- Prefer composition and inheritance over monkey patching.
- Use existing upstream components instead of duplicating their implementation.
- Use a separate entry point for the extended application when needed.
- Modify upstream source files for custom functionality only when no practical alternative exists and explicit approval has been obtained.
- Keep the original application independently functional.
- Do not implement GUI functionality until the core download, cache, and archive mechanisms are stable.

## 5. Data integrity

- Never silently delete downloaded images, existing archives, or cached data.
- Never invalidate the entire cache automatically.
- Preserve valid existing files whenever possible.
- Reuse valid cached images when appropriate.
- Preserve original image quality unless conversion is explicitly required.
- Do not silently create incomplete or corrupted archives.
- Prefer atomic file writes and safe replacement of existing files.
- Ensure failed operations do not destroy previously valid results.
- Clean up temporary files created by the application.

## 6. Network and security

- Never expose authentication tokens, cookies, or other sensitive information in logs.
- Do not transmit authentication credentials to untrusted destinations.
- Respect server rate limits and access restrictions.
- Prefer bounded retries and explicit network timeouts.
- Validate externally supplied data before using it in filesystem operations.
- Do not disable security mechanisms as a workaround for application errors.

## 7. Dependencies

- Avoid introducing unnecessary dependencies.
- Prefer the Python standard library when practical.
- Do not upgrade or replace existing dependencies without explicit approval.
- Do not introduce additional frameworks for simple tasks.
- Clearly justify any proposed dependency changes.

## 8. Testing

- Add isolated regression tests for bug fixes.
- Prefer the standard Python testing library when practical.
- Use temporary directories and mock network requests.
- Do not use real user data, credentials, or downloaded manga in automated tests.
- Run relevant tests after modifying code.
- Run the existing test suite whenever possible.
- Never modify tests solely to conceal a regression.
- Never claim that tests passed unless they were actually executed.
- Explicitly report tests that could not be executed.

## 9. Development workflow

For every implementation task:

1. Inspect the current implementation.
2. Verify the reported problem.
3. Identify the minimum necessary changes.
4. Implement only the requested changes.
5. Add or update relevant tests.
6. Run validation and regression tests.
7. Review the final diff for unintended changes.
8. Provide a concise implementation report.

For analysis-only tasks, do not modify project files.

If a task requires changes outside its defined scope, explain the reason before proceeding.

## 10. Git workflow

- Inspect the current branch and working tree before making changes.
- Preserve existing user modifications.
- Never revert unrelated changes.
- Never create, delete, or switch branches without explicit permission.
- Never commit, push, merge, or rebase without explicit permission.
- Never perform destructive Git operations without explicit permission.
- Keep changes focused and suitable for independent review.
- Do not include fork-specific configuration or development instructions in upstream pull requests.

## 11. Reporting

- Provide reports in Russian.
- Keep implementation reports concise and factual.
- Reference affected files and functions.
- Clearly distinguish verified facts from assumptions.
- Report unresolved issues, limitations, and potential regressions.
- Include test execution results and relevant commands.
- Do not invent test results, problems, or technical conclusions.
- Do not repeat the entire project audit unless explicitly requested.
- At the end of every completed implementation task, provide a ready-to-use Git commit command.
- Follow the Conventional Commits format.
- Write commit messages in English.
- Keep commit messages concise, specific, and descriptive of the actual changes.
- The commit command must be the final line of the report.
- Do not provide a commit command for analysis-only tasks or when no files were changed.
- Never execute the commit command without explicit user approval.

## 12. Scope control

- Follow the current task scope.
- Do not implement future roadmap items prematurely.
- Do not introduce speculative functionality.
- Do not change project architecture without explicit approval.
- Do not update this file without explicit approval.

Correctness, data integrity, and upstream compatibility take precedence over implementation speed.

## 13. Code formatting and file conventions

- Use LF line endings for all new text files unless otherwise specified in .gitattributes.
- Preserve the existing line endings of upstream source files.
- Never introduce unrelated line-ending changes.
- Use UTF-8 encoding for new text files.
- Preserve the existing code style of upstream files.
- Do not perform unrelated formatting or whitespace changes.
- Do not apply repository-wide formatting or line-ending normalization without explicit approval.
