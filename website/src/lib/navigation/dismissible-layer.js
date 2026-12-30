/**
 * @param {(target: EventTarget | null) => boolean} isInside
 * @param {() => void} onDismiss
 * @param {Pick<Document, "addEventListener" | "removeEventListener">} eventTarget
 * @returns {() => void}
 */
export function installDismissibleLayer(isInside, onDismiss, eventTarget) {
	/** @param {PointerEvent} event */
	const onPointerDown = (event) => {
		if (!isInside(event.target)) onDismiss();
	};
	/** @param {KeyboardEvent} event */
	const onKeyDown = (event) => {
		if (event.key === "Escape") onDismiss();
	};

	eventTarget.addEventListener("pointerdown", onPointerDown);
	eventTarget.addEventListener("keydown", onKeyDown);

	return () => {
		eventTarget.removeEventListener("pointerdown", onPointerDown);
		eventTarget.removeEventListener("keydown", onKeyDown);
	};
}
