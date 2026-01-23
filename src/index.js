import '../klaro/dist/klaro.js';
import config from '../config/klaro-config.js';

window.klaro.setup(config);

document.addEventListener("DOMContentLoaded", () => {
    document.getElementById("open-klaro")?.addEventListener("click", (e) => {
        e.preventDefault();
        window.klaro?.show?.(null, true);
    });
});