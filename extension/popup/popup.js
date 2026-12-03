const RULESET_ID = "main_blocklist";
const toggle = document.getElementById("toggle");
const statusText = document.getElementById("statusText");
const statusDot = document.getElementById("statusDot");
const hint = document.getElementById("hint");

function render(enabled) {
  toggle.checked = enabled;
  statusText.textContent = enabled ? "Protection is ON" : "Protection is OFF";
  statusDot.classList.toggle("on", enabled);
  hint.textContent = enabled
    ? "The built-in ad and tracker rules are active."
    : "Turn protection on to apply the built-in blocklist.";
}

async function loadState() {
  try {
    const enabled = await browser.declarativeNetRequest.getEnabledRulesets();
    render(enabled.includes(RULESET_ID));
  } catch (error) {
    statusText.textContent = "Extension API unavailable";
    hint.textContent = "This starter needs to be packaged as a Safari Web Extension in Xcode.";
    toggle.disabled = true;
  }
}

toggle.addEventListener("change", async () => {
  toggle.disabled = true;
  try {
    if (toggle.checked) {
      await browser.declarativeNetRequest.updateEnabledRulesets({ enableRulesetIds: [RULESET_ID] });
    } else {
      await browser.declarativeNetRequest.updateEnabledRulesets({ disableRulesetIds: [RULESET_ID] });
    }
    render(toggle.checked);
  } catch (error) {
    render(!toggle.checked);
    hint.textContent = "Could not change protection. Check Safari extension permissions.";
  } finally {
    toggle.disabled = false;
  }
});

loadState();