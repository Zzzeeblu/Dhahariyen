import Alpine from 'alpinejs';

window.Alpine = Alpine;

window.warungkuFormatRp = function (value) {
    const num = Math.round(Number(value || 0));
    const sign = num < 0 ? '-' : '';
    return `${sign}Rp ${Math.abs(num).toLocaleString('id-ID')}`;
};

window.warungkuUuid = function () {
    if (window.crypto && typeof window.crypto.randomUUID === 'function') {
        return window.crypto.randomUUID();
    }
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, (c) => {
        const r = (Math.random() * 16) | 0;
        const v = c === 'x' ? r : (r & 0x3) | 0x8;
        return v.toString(16);
    });
};

window.warungkuCartKey = (kodeQr) => `warungku_cart_${kodeQr}`;
window.warungkuFulfillmentKey = (kodeQr) => `warungku_fulfillment_${kodeQr}`;
window.warungkuTokenKey = (nomor) => `warungku_token_${nomor}`;

window.warungkuReadCart = function (kodeQr) {
    try {
        const raw = localStorage.getItem(window.warungkuCartKey(kodeQr));
        const parsed = raw ? JSON.parse(raw) : [];
        return Array.isArray(parsed) ? parsed : [];
    } catch {
        return [];
    }
};

window.warungkuSaveCart = function (kodeQr, items) {
    try {
        localStorage.setItem(window.warungkuCartKey(kodeQr), JSON.stringify(items));
    } catch {}
};

window.warungkuClearCart = function (kodeQr) {
    try {
        localStorage.removeItem(window.warungkuCartKey(kodeQr));
    } catch {}
};

Alpine.start();
