// Display system information
document.getElementById('platform').textContent = process.platform;
document.getElementById('node-version').textContent = process.versions.node;
document.getElementById('electron-version').textContent = process.versions.electron;

// Button action
document.getElementById('btn-action').addEventListener('click', () => {
    const messages = [
        'Hello from WinBee!',
        'Electron is awesome!',
        'Built with Docker!',
        'Ready for Windows!',
        'Cross-platform ready!'
    ];

    const randomMessage = messages[Math.floor(Math.random() * messages.length)];
    document.getElementById('message').textContent = randomMessage;
});
