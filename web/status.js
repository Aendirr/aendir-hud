const ORDER = ['voice', 'health', 'armour', 'hunger', 'thirst', 'stress', 'stamina', 'oxygen'];

const ICONS = {
    voice: 'M12 14a3 3 0 0 0 3-3V5a3 3 0 0 0-6 0v6a3 3 0 0 0 3 3zm5-3a5 5 0 0 1-10 0H5a7 7 0 0 0 6 6.9V21h2v-3.1A7 7 0 0 0 19 11z',
    health: 'M12 21s-7.5-4.6-9.8-9.2A5.6 5.6 0 0 1 12 5.6a5.6 5.6 0 0 1 9.8 6.2C19.5 16.4 12 21 12 21z',
    armour: 'M12 2l8 3v6c0 5.2-3.4 9.3-8 11-4.6-1.7-8-5.8-8-11V5z',
    hunger: 'M7 2v8a2 2 0 0 0 2 2v10h2V2h-1v7H9V2H8v7H7.5V2zm9 0c-1.9 0-3 2.4-3 5v6h2v9h2V2z',
    thirst: 'M12 2s7 7.6 7 12.2A7 7 0 0 1 5 14.2C5 9.6 12 2 12 2z',
    stress: 'M13 2L4 14h7l-1 8 9-12h-7z',
    stamina: 'M13.5 5.5a2 2 0 1 0 0-4 2 2 0 0 0 0 4zM9.8 8.9L7 23h2.1l1.8-8 2.1 2v6h2v-7.5l-2.1-2 .6-3A7.3 7.3 0 0 0 19 13v-2c-1.9 0-3.5-1-4.3-2.4l-1-1.6a2 2 0 0 0-2.6-.7L6 8.6V13h2V9.9z',
    oxygen: 'M7 10a3 3 0 1 0 0 6 3 3 0 0 0 0-6zm9-6a4 4 0 1 0 0 8 4 4 0 0 0 0-8zm-1 10a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5z',
};

const stats = {};

const createStat = (key, color) => {
    const node = document.createElement('div');
    node.className = `stat ${key}`;
    node.style.setProperty('--color', color);
    node.innerHTML = `
        <div class="stat-head">
            <svg viewBox="0 0 24 24"><path d="${ICONS[key]}"></path></svg>
            <span class="stat-value"></span>
        </div>
        <div class="line"><div></div></div>`;
    return node;
};

const buildDock = (config) => {
    const dock = document.getElementById('dock');
    dock.replaceChildren();
    ORDER.filter((key) => config.status[key]).forEach((key) => {
        stats[key] = createStat(key, config.colors[key]);
        dock.appendChild(stats[key]);
    });
};

const setStat = (key, value, visible = true, label) => {
    const node = stats[key];
    if (!node) return;
    node.classList.toggle('hidden', !visible);
    if (!visible) return;
    const percent = Math.max(0, Math.min(100, Math.round(value)));
    node.querySelector('.line > div').style.width = `${percent}%`;
    node.querySelector('.stat-value').textContent = label ?? `${percent}%`;
    node.classList.toggle('low', key !== 'stress' && key !== 'voice' && percent <= 15);
};

const setVoice = (voice, labels) => {
    const node = stats.voice;
    if (!node) return;
    setStat('voice', (voice.level / 3) * 100, true, labels[voice.level - 1] || '');
    node.classList.toggle('talking', voice.talking);
    let badge = node.querySelector('.badge');
    if (voice.radio && !badge) {
        badge = document.createElement('span');
        badge.className = 'badge';
        badge.textContent = 'RADIO';
        node.querySelector('.stat-head').appendChild(badge);
    }
    if (!voice.radio && badge) badge.remove();
};

const updateStatus = (status, labels) => {
    setVoice(status.voice, labels);
    setStat('health', status.health);
    setStat('armour', status.armour, status.armour > 0);
    setStat('hunger', status.hunger);
    setStat('thirst', status.thirst);
    setStat('stress', status.stress, status.stress > 0);
    setStat('stamina', status.stamina, status.stamina < 100);
    setStat('oxygen', status.oxygen || 0, status.oxygen !== false);
};
