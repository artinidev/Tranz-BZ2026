import React from 'react';
import { X } from 'lucide-react';

export interface ThemeSettings {
    primaryColor: string;
    backgroundColor: string;
    fontFamily: string;
}

interface ThemeSettingsPanelProps {
    settings: ThemeSettings;
    onUpdate: (settings: ThemeSettings) => void;
    onClose: () => void;
}

export default function ThemeSettingsPanel({ settings, onUpdate, onClose }: ThemeSettingsPanelProps) {
    const handleChange = (key: keyof ThemeSettings, value: string) => {
        onUpdate({ ...settings, [key]: value });
    };

    return (
        <div style={{
            position: 'absolute',
            top: '60px',
            right: '20px',
            width: '300px',
            backgroundColor: 'white',
            borderRadius: '8px',
            boxShadow: '0 4px 20px rgba(0,0,0,0.15)',
            padding: '20px',
            zIndex: 100,
            border: '1px solid #eee'
        }}>
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '20px' }}>
                <h3 style={{ margin: 0, fontSize: '1.1rem', fontWeight: 600 }}>Theme Settings</h3>
                <button onClick={onClose} style={{ background: 'none', border: 'none', cursor: 'pointer', padding: '4px' }}>
                    <X size={20} />
                </button>
            </div>

            <div style={{ marginBottom: '16px' }}>
                <label style={{ display: 'block', marginBottom: '8px', fontSize: '0.9rem', fontWeight: 500 }}>Primary Color</label>
                <div style={{ display: 'flex', gap: '8px', alignItems: 'center' }}>
                    <input
                        type="color"
                        value={settings.primaryColor}
                        onChange={(e) => handleChange('primaryColor', e.target.value)}
                        style={{ width: '40px', height: '40px', padding: 0, border: 'none', borderRadius: '4px', cursor: 'pointer' }}
                    />
                    <input
                        type="text"
                        value={settings.primaryColor}
                        onChange={(e) => handleChange('primaryColor', e.target.value)}
                        style={{ flex: 1, padding: '8px', border: '1px solid #ccc', borderRadius: '4px' }}
                    />
                </div>
            </div>

            <div style={{ marginBottom: '16px' }}>
                <label style={{ display: 'block', marginBottom: '8px', fontSize: '0.9rem', fontWeight: 500 }}>Background Color</label>
                <div style={{ display: 'flex', gap: '8px', alignItems: 'center' }}>
                    <input
                        type="color"
                        value={settings.backgroundColor}
                        onChange={(e) => handleChange('backgroundColor', e.target.value)}
                        style={{ width: '40px', height: '40px', padding: 0, border: 'none', borderRadius: '4px', cursor: 'pointer' }}
                    />
                    <input
                        type="text"
                        value={settings.backgroundColor}
                        onChange={(e) => handleChange('backgroundColor', e.target.value)}
                        style={{ flex: 1, padding: '8px', border: '1px solid #ccc', borderRadius: '4px' }}
                    />
                </div>
            </div>

            <div style={{ marginBottom: '16px' }}>
                <label style={{ display: 'block', marginBottom: '8px', fontSize: '0.9rem', fontWeight: 500 }}>Font Family</label>
                <select
                    value={settings.fontFamily}
                    onChange={(e) => handleChange('fontFamily', e.target.value)}
                    style={{ width: '100%', padding: '8px', border: '1px solid #ccc', borderRadius: '4px' }}
                >
                    <option value="Inter, sans-serif">Inter (Modern)</option>
                    <option value="Outfit, sans-serif">Outfit (Stylish)</option>
                    <option value="Arial, sans-serif">Arial (Safe)</option>
                    <option value="Georgia, serif">Georgia (Serif)</option>
                    <option value="'Courier New', monospace">Courier New (Mono)</option>
                </select>
            </div>
        </div>
    );
}
