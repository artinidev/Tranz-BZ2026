import React, { useRef } from 'react';
import styles from './BuilderLayout.module.css';
import { Download, Upload, FileCode, Undo, Redo, Monitor, Smartphone, Settings } from 'lucide-react';

interface BuilderLayoutProps {
    children: React.ReactNode;
    sidebar: React.ReactNode;
    onSave?: () => void;
    onLoad?: (file: File) => void;
    onExport?: () => void;
    onUndo?: () => void;
    onRedo?: () => void;
    canUndo?: boolean;
    canRedo?: boolean;
    viewMode?: 'desktop' | 'mobile';
    onViewModeChange?: (mode: 'desktop' | 'mobile') => void;
    onOpenSettings?: () => void;
}

export default function BuilderLayout({
    children,
    sidebar,
    onSave,
    onLoad,
    onExport,
    onUndo,
    onRedo,
    canUndo,
    canRedo,
    viewMode = 'desktop',
    onViewModeChange,
    onOpenSettings
}: BuilderLayoutProps) {
    const fileInputRef = useRef<HTMLInputElement>(null);

    const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
        const file = e.target.files?.[0];
        if (file && onLoad) {
            onLoad(file);
        }
        if (fileInputRef.current) {
            fileInputRef.current.value = '';
        }
    };

    return (
        <div className={styles.container}>
            <header className={styles.header}>
                <div className={styles.logo}>Newsletter Builder</div>
                <div className={styles.actions}>
                    <div style={{ display: 'flex', gap: '8px', marginRight: '16px', borderRight: '1px solid var(--border)', paddingRight: '16px' }}>
                        <button
                            className={styles.button}
                            onClick={() => onViewModeChange?.('desktop')}
                            title="Desktop View"
                            style={{ backgroundColor: viewMode === 'desktop' ? 'var(--surface-hover)' : 'transparent' }}
                        >
                            <Monitor size={16} />
                        </button>
                        <button
                            className={styles.button}
                            onClick={() => onViewModeChange?.('mobile')}
                            title="Mobile View"
                            style={{ backgroundColor: viewMode === 'mobile' ? 'var(--surface-hover)' : 'transparent' }}
                        >
                            <Smartphone size={16} />
                        </button>
                    </div>

                    <div style={{ display: 'flex', gap: '8px', marginRight: '16px', borderRight: '1px solid var(--border)', paddingRight: '16px' }}>
                        <button
                            className={styles.button}
                            onClick={onUndo}
                            disabled={!canUndo}
                            title="Undo"
                            style={{ opacity: canUndo ? 1 : 0.5, cursor: canUndo ? 'pointer' : 'not-allowed' }}
                        >
                            <Undo size={16} />
                        </button>
                        <button
                            className={styles.button}
                            onClick={onRedo}
                            disabled={!canRedo}
                            title="Redo"
                            style={{ opacity: canRedo ? 1 : 0.5, cursor: canRedo ? 'pointer' : 'not-allowed' }}
                        >
                            <Redo size={16} />
                        </button>
                    </div>

                    {/* Settings Button */}
                    <button className={styles.button} onClick={onOpenSettings} title="Theme Settings" style={{ marginRight: '16px' }}>
                        <Settings size={16} style={{ marginRight: 8 }} /> Theme
                    </button>

                    <input
                        type="file"
                        ref={fileInputRef}
                        style={{ display: 'none' }}
                        accept=".json"
                        onChange={handleFileChange}
                    />
                    <button className={styles.button} onClick={onSave} title="Save to JSON">
                        <Download size={16} style={{ marginRight: 8 }} /> Save
                    </button>
                    <button className={styles.button} onClick={() => fileInputRef.current?.click()} title="Load from JSON">
                        <Upload size={16} style={{ marginRight: 8 }} /> Load
                    </button>
                    <button className={`${styles.button} ${styles.primary}`} onClick={onExport} title="Export HTML">
                        <FileCode size={16} style={{ marginRight: 8 }} /> Export
                    </button>
                </div>
            </header>
            <div className={styles.main}>
                <aside className={styles.sidebar}>
                    {sidebar}
                </aside>
                <main className={styles.canvas}>
                    {children}
                </main>
            </div>
        </div>
    );
}
