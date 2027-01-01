# hotngui-marketplace

Skills for coding agents that I use to build apps for Apple platforms, and that I think are useful to others too. They follow the [Agent Skills](https://agentskills.io) format, so they are not only for Claude Code but also for Codex, Cursor and others.

## Install

### Claude Code

Add the marketplace once:

```
/plugin marketplace add hotngui/hotngui-marketplace
```

Then install the skills you want, by name:

```
/plugin install auditing-apple-frameworks@hotngui-marketplace
```

Run `/reload-plugins` or start a new session, and the skill is ready.

To get the latest version later, run this in a terminal:

```
claude plugin marketplace update hotngui-marketplace
claude plugin update auditing-apple-frameworks@hotngui-marketplace
```

Then run `/reload-plugins` in Claude Code, or start a new session.

### Codex, Cursor and other agents

Run one of these, and pick your agent when asked. The skill is then there in all your projects. The first needs [Node.js](https://nodejs.org), the second [GitHub CLI](https://cli.github.com):

```
npx skills add -g hotngui/hotngui-marketplace --skill auditing-apple-frameworks
```

```
gh skill install --scope user hotngui/hotngui-marketplace auditing-apple-frameworks
```

To get the latest version later, run `npx skills update -g` or `gh skill update`.

## Skills

### auditing-apple-frameworks

Finds the code in your Xcode project that an Apple framework could replace, and writes a report about it. There are two good reasons to use it:

1. **You raised the minimum OS version of your project.** There may be newer frameworks that you can now use in place of your own code.
2. **You build with AI agents.** Claude and others have a habit of reinventing things instead of using what Apple already provides.

Ask for it in your own words:

> We raised the minimum version to iOS 26. Is there custom code that an Apple framework could replace now?

or, in Claude Code, start it by name with `/auditing-apple-frameworks:auditing-apple-frameworks`.

For each piece of custom code the report says **Replace**, **Consider** or **Keep**, names the Apple API and the OS version it needs, and says what you would lose. Your code is not changed.

You need a Mac with Xcode, because the skill looks APIs up in the installed SDK. It has been tested with Claude and, on small sample projects, with Codex.

## Contributing

Ideas and fixes are welcome: open an issue or a pull request.

## License

[MIT](LICENSE)
