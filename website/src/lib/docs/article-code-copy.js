/**
 * @param {Document} root
 * @param {{ writeText(text: string): Promise<void> } | undefined} clipboard
 */
export function installArticleCodeCopy(root, clipboard) {
	for (const pre of root.querySelectorAll(".article-content pre")) {
		if (pre.querySelector("button")) continue;

		const button = pre.ownerDocument.createElement("button");
		button.type = "button";
		button.className = "code-copy";
		button.textContent = "Copy";
		button.setAttribute("aria-label", "Copy code to clipboard");
		button.addEventListener("click", async () => {
			const code = pre.querySelector("code")?.textContent ?? "";
			if (!clipboard) {
				button.textContent = "Copy failed";
				return;
			}
			try {
				await clipboard.writeText(code);
				button.textContent = "Copied";
			} catch {
				button.textContent = "Copy failed";
				return;
			}
			setTimeout(() => { button.textContent = "Copy"; }, 1600);
		});
		pre.append(button);
	}
}
