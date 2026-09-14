import { reactShinyInput } from 'reactR';
import React, { useState, useEffect, useRef } from 'react';
import './SelectLanguage.css';

const MOBILE_BREAKPOINT = 768;

const normaliseCode = (code) => (code == null ? '' : String(code).toUpperCase());

const SelectLanguage = ({ configuration, value, setValue }) => {
    // Layout options (set from R via select_languageInput()).
    //   position: "fixed"  -> floating button, bottom-left corner (default, legacy behaviour)
    //             "inline" -> rendered in normal document flow (e.g. inside a navbar)
    //   display:  "auto"   -> horizontal menu on desktop, modal on mobile (legacy behaviour)
    //             "modal"  -> always open the modal
    //             "menu"   -> always open the horizontal menu
    const position = configuration.position === 'inline' ? 'inline' : 'fixed';
    const display = ['auto', 'modal', 'menu'].includes(configuration.display)
        ? configuration.display
        : 'auto';

    const [selectedLanguage, setSelectedLanguage] = useState(normaliseCode(value));
    const [isMenuOpen, setIsMenuOpen] = useState(false);
    const [isMobile, setIsMobile] = useState(window.innerWidth <= MOBILE_BREAKPOINT);
    const containerRef = useRef(null);

    const useModal = display === 'modal' || (display === 'auto' && isMobile);

    // Keep the highlighted flag in sync when the value is changed from the
    // server (updateSelect_languageInput) - reactR re-renders with a new prop.
    useEffect(() => {
        setSelectedLanguage(normaliseCode(value));
    }, [value]);

    useEffect(() => {
        const handleResize = () => setIsMobile(window.innerWidth <= MOBILE_BREAKPOINT);
        window.addEventListener('resize', handleResize);
        return () => window.removeEventListener('resize', handleResize);
    }, []);

    // Click outside closes the horizontal menu (the modal closes via its backdrop).
    useEffect(() => {
        const handleClickOutside = (event) => {
            if (containerRef.current && !containerRef.current.contains(event.target)) {
                setIsMenuOpen(false);
            }
        };
        if (isMenuOpen && !useModal) {
            document.addEventListener('mousedown', handleClickOutside);
        }
        return () => document.removeEventListener('mousedown', handleClickOutside);
    }, [isMenuOpen, useModal]);

    // Escape closes either variant.
    useEffect(() => {
        if (!isMenuOpen) return undefined;
        const handleKeyDown = (event) => {
            if (event.key === 'Escape') setIsMenuOpen(false);
        };
        document.addEventListener('keydown', handleKeyDown);
        return () => document.removeEventListener('keydown', handleKeyDown);
    }, [isMenuOpen]);

    const handleLanguageSelect = (abbr) => {
        setSelectedLanguage(abbr);
        setIsMenuOpen(false);
        setValue(abbr.toLowerCase());
    };

    // Close modal when clicking on backdrop (not content)
    const handleModalBackdropClick = (event) => {
        if (event.target === event.currentTarget) {
            setIsMenuOpen(false);
        }
    };

    // Get CSS class for language flag (uses bundled CSS)
    const getFlagClass = (lang) => `language-flag language-flag-${lang.toLowerCase()}`;

    const isSelected = (lang) => selectedLanguage === normaliseCode(lang);

    const renderItems = (itemClass) =>
        configuration.languages.map(({ name, lang }) => (
            <button
                key={lang}
                type="button"
                title={name}
                aria-label={name}
                className={`${itemClass} ${getFlagClass(lang)} ${isSelected(lang) ? 'language-select-menu-item-selected' : ''}`}
                onClick={() => handleLanguageSelect(normaliseCode(lang))}
            >
                {normaliseCode(lang)}
            </button>
        ));

    return (
        <div
            className={`language-select-container language-select-container--${position} language-select-container--${useModal ? 'modal' : 'menu'}`}
            ref={containerRef}
        >
            <div
                className="language-select-radial-button language-flag language-flag-main"
                role="button"
                aria-haspopup="true"
                aria-expanded={isMenuOpen}
                onClick={() => setIsMenuOpen(!isMenuOpen)}
            />

            {useModal ? (
                <div
                    className={`language-select-modal ${isMenuOpen ? 'view' : ''}`}
                    onClick={handleModalBackdropClick}
                >
                    <div className="language-select-modal-content">
                        <div className="language-select-modal-options">
                            {renderItems('language-select-modal-item')}
                        </div>
                    </div>
                </div>
            ) : (
                <div className={`language-select-menu ${isMenuOpen ? 'open' : 'closed'}`}>
                    {renderItems('language-select-menu-item')}
                </div>
            )}
        </div>
    );
};

export default function initSelectLanguage(){
  return reactShinyInput(
    '.select_language',
    'language.selector.select_language',
    SelectLanguage);
}
