const THEME_KEY = "mochi-theme";

/** @param {{ getItem(key: string): string | null }} storage */
export function getThemePreference(storage) {
	try {
		const preference = storage.getItem(THEME_KEY);
		return preference === "light" || preference === "dark" ? preference : null;
	} catch (error) {
		console.warn("Mochi could not read the saved theme preference.", error);
		return null;
	}
}

/**
 * @param {{ setItem(key: string, value: string): void }} storage
 * @param {"light" | "dark"} theme
 */
export function setThemePreference(storage, theme) {
	if (theme !== "light" && theme !== "dark") {
		throw new Error(`Unsupported theme "${theme}".`);
	}

	try {
		storage.setItem(THEME_KEY, theme);
		return true;
	} catch (error) {
		console.warn("Mochi could not save the theme preference.", error);
		return false;
	}
}
