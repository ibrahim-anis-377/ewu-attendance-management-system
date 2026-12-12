prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.2'
,p_default_workspace_id=>14793383985678483546
,p_default_application_id=>167853
,p_default_id_offset=>0
,p_default_owner=>'WKSP_IBRAHIMANIS377'
);
end;
/
 
prompt APPLICATION 167853 - EWU Attendance
--
-- Application Export:
--   Application:     167853
--   Name:            EWU Attendance
--   Date and Time:   22:21 Saturday December 12, 2026
--   Exported By:     2025-1-60-080@STD.EWUBD.EDU
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     21
--       Items:                   64
--       Validations:              3
--       Processes:               29
--       Regions:                 51
--       Buttons:                 43
--       Dynamic Actions:          8
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  3
--         Breadcrumbs:            1
--           Entries:             11
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                   8
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.2
--   Instance ID:     63113759365424
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_IBRAHIMANIS377')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'EWU Attendance')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'EWU-ATTENDANCE')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'C6913129B06C70BE1EDD286B99458CD7C0043BE50376E5B36E7D7A988C25624D'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(16591144256279747801)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'EWU Attendance'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'EWU Attendance'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201230633Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461374105203
,p_version_scn=>'15864749171994'
,p_print_server_type=>'INSTANCE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:19:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(16591145145994747817)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:js-defaultCollapsed:js-navCollapsed--hidden:t-TreeNav--styleA'
,p_css_file_urls=>'#APP_FILES#ewu#MIN#.css'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(16591145950552747838)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591139810491747762)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591140197153747763)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591140415315747764)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591140721286747765)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591141018004747766)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591141330695747766)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591141630526747767)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591141968758747768)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591142276580747769)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591142522497747769)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591142898472747770)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591143180991747771)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591143475017747771)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(16591143709859747772)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16591145950552747838)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592820814313754437)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592821497746754438)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(16592820814313754437)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592821965203754448)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(16592820814313754437)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16591145145994747817)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:-fJdLma5dxDk7W5tE3NFcIgDj6yUO026EWx73uErBEY'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261201124935Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592679356608752464)
,p_list_item_display_sequence=>8
,p_list_item_link_text=>'Attendance Record'
,p_static_id=>'attendance'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-check-square-o'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261201124923Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592658906783751759)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Class Sessions'
,p_static_id=>'class-sessions'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-calendar'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105445Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592606268391749449)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Courses'
,p_static_id=>'courses'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-book'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220412Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105401Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592726893779754286)
,p_list_item_display_sequence=>5
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:19:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-dashboard'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261128201632Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592642690453750976)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Enrollments'
,p_static_id=>'enrollments'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-user-plus'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105431Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592719184701754244)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Exam Eligibility'
,p_static_id=>'exam-eligibility'
,p_list_item_link_target=>'f?p=&APP_ID.:18:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-check-circle-o'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105604Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592584023618748586)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Faculty'
,p_static_id=>'faculty'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-user'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105346Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592698990390753393)
,p_list_item_display_sequence=>9
,p_list_item_link_text=>'Leave Applications'
,p_static_id=>'leave-applications'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-envelope-o'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201124935Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592625327597750217)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Sections'
,p_static_id=>'sections'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-th-large'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105416Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16591163992319748059)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Students'
,p_static_id=>'students'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-graduation-cap'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220358Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105330Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(19381008901353202874)
,p_list_item_display_sequence=>7
,p_list_item_link_text=>'Take Attendance'
,p_static_id=>'take-attendance'
,p_list_item_link_target=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-hand-pointer-o'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'20'
,p_created_on=>wwv_flow_imp.dz('20261201120331Z')
,p_updated_on=>wwv_flow_imp.dz('20261201120628Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(16592813924935754403)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:vMWpmWuAa-1AJ3sbLMtyR9U3Z5P40H4D2_co_rK8QVk'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592817487236754418)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Attendance'
,p_static_id=>'attendance'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592816990780754418)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Class Sessions'
,p_static_id=>'class-sessions'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592815433355754416)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Courses'
,p_static_id=>'courses'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592818981075754420)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Dashboard'
,p_static_id=>'dashboard'
,p_list_item_link_target=>'f?p=&APP_ID.:19:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-dashboard'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592816438846754417)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Enrollments'
,p_static_id=>'enrollments'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592818419713754420)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Exam Eligibility'
,p_static_id=>'exam-eligibility'
,p_list_item_link_target=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592814961276754415)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Faculty'
,p_static_id=>'faculty'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592817965193754419)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Leave Applications'
,p_static_id=>'leave-applications'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592815994891754417)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Sections'
,p_static_id=>'sections'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(16592814498772754415)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Students'
,p_static_id=>'students'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/ewu_css
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '2F2A2045575520417474656E64616E6365202D2047726F75702034207468656D65202A2F0A3A726F6F74207B0A20202D2D6577752D6E6176793A20233146334135463B0A20202D2D6577752D6E6176792D323A20233242344337453B0A20202D2D657775';
wwv_flow_imp.g_varchar2_table(2) := '2D676F6C643A20234339413232373B0A20202D2D6577752D677265656E3A20233245394535423B0A20202D2D6577752D616D6265723A20234530413130303B0A20202D2D6577752D7265643A20234439324432303B0A20202D2D6577752D626C75653A20';
wwv_flow_imp.g_varchar2_table(3) := '233235363345423B0A20202D2D75742D70616C657474652D7072696D6172793A20233146334135463B0A20202D2D75742D70616C657474652D7072696D6172792D636F6E74726173743A20234646464646463B0A20202D2D75742D6865616465722D6261';
wwv_flow_imp.g_varchar2_table(4) := '636B67726F756E642D636F6C6F723A20233146334135463B0A20202D2D75742D6865616465722D746578742D636F6C6F723A20234646464646463B0A7D0A0A2F2A20486561646572202A2F0A2E742D4865616465722D6272616E64696E67207B20626163';
wwv_flow_imp.g_varchar2_table(5) := '6B67726F756E643A20766172282D2D6577752D6E617679293B20626F726465722D626F74746F6D3A2033707820736F6C696420766172282D2D6577752D676F6C64293B207D0A2E742D4865616465722D6C6F676F2C202E742D4865616465722D6C6F676F';
wwv_flow_imp.g_varchar2_table(6) := '20612C202E742D4865616465722D6C6F676F2D6C696E6B207B20636F6C6F723A20234646464646463B20666F6E742D7765696768743A203630303B206C65747465722D73706163696E673A202E3270783B207D0A2E742D4865616465722D6E6176426172';
wwv_flow_imp.g_varchar2_table(7) := '202E742D427574746F6E2C202E742D4865616465722D636F6E74726F6C73202E742D427574746F6E2C202E742D4865616465722D6E6176426172202E742D427574746F6E202E6661207B20636F6C6F723A20234646464646463B207D0A0A2F2A20427574';
wwv_flow_imp.g_varchar2_table(8) := '746F6E73202A2F0A2E742D427574746F6E2D2D686F74207B206261636B67726F756E642D636F6C6F723A20766172282D2D6577752D6E617679293B20626F726465722D636F6C6F723A20766172282D2D6577752D6E617679293B20636F6C6F723A202346';
wwv_flow_imp.g_varchar2_table(9) := '46464646463B207D0A2E742D427574746F6E2D2D686F743A686F7665722C202E742D427574746F6E2D2D686F743A666F637573207B206261636B67726F756E642D636F6C6F723A20766172282D2D6577752D6E6176792D32293B20626F726465722D636F';
wwv_flow_imp.g_varchar2_table(10) := '6C6F723A20766172282D2D6577752D6E6176792D32293B207D0A2E742D427574746F6E207B20626F726465722D7261646975733A203870783B207D0A0A2F2A20526567696F6E73202A2F0A2E742D526567696F6E2C202E742D4952522D726567696F6E20';
wwv_flow_imp.g_varchar2_table(11) := '7B20626F726465722D7261646975733A20313270783B20626F782D736861646F773A2030203170782033707820726762612831362C32342C34302C2E3038292C2030203170782032707820726762612831362C32342C34302C2E3034293B207D0A2E742D';
wwv_flow_imp.g_varchar2_table(12) := '526567696F6E2D686561646572207B20626F726465722D746F702D6C6566742D7261646975733A20313270783B20626F726465722D746F702D72696768742D7261646975733A20313270783B207D0A2E742D526567696F6E2D7469746C65207B20636F6C';
wwv_flow_imp.g_varchar2_table(13) := '6F723A20766172282D2D6577752D6E617679293B20666F6E742D7765696768743A203630303B207D0A0A2F2A20496E746572616374697665207265706F7274207461626C6573202A2F0A2E612D4952522D7461626C652074682C202E612D4952522D6865';
wwv_flow_imp.g_varchar2_table(14) := '61646572207B206261636B67726F756E643A20234632463546393B20636F6C6F723A20766172282D2D6577752D6E617679293B20666F6E742D7765696768743A203630303B207D0A2E612D4952522D7461626C652074723A6E74682D6368696C64286576';
wwv_flow_imp.g_varchar2_table(15) := '656E29207464207B206261636B67726F756E643A20234641464246443B207D0A2E612D4952522D7461626C652074723A686F766572207464207B206261636B67726F756E643A20234545463346413B207D0A0A2F2A205374617475732062616467657320';
wwv_flow_imp.g_varchar2_table(16) := '2A2F0A2E6577752D6261646765207B0A2020646973706C61793A20696E6C696E652D626C6F636B3B2070616464696E673A2032707820313070783B20626F726465722D7261646975733A2039393970783B0A2020666F6E742D73697A653A20313270783B';
wwv_flow_imp.g_varchar2_table(17) := '20666F6E742D7765696768743A203630303B206C696E652D6865696768743A20313870783B2077686974652D73706163653A206E6F777261703B0A20206261636B67726F756E643A20234545463146353B20636F6C6F723A20233334343035343B0A7D0A';
wwv_flow_imp.g_varchar2_table(18) := '2E6577752D62616467655B646174612D733D22476F6F64225D2C202E6577752D62616467655B646174612D733D22456C696769626C65225D2C202E6577752D62616467655B646174612D733D2250726573656E74225D2C0A2E6577752D62616467655B64';
wwv_flow_imp.g_varchar2_table(19) := '6174612D733D22417070726F766564225D2C202E6577752D62616467655B646174612D733D2248656C64225D207B206261636B67726F756E643A20234536463445413B20636F6C6F723A20233145374233343B207D0A2E6577752D62616467655B646174';
wwv_flow_imp.g_varchar2_table(20) := '612D733D225761726E696E67225D2C202E6577752D62616467655B646174612D733D224C617465225D2C202E6577752D62616467655B646174612D733D2250656E64696E67225D2C0A2E6577752D62616467655B646174612D733D224D616B657570225D';
wwv_flow_imp.g_varchar2_table(21) := '207B206261636B67726F756E643A20234646463444363B20636F6C6F723A20233841363130303B207D0A2E6577752D62616467655B646174612D733D224174205269736B225D2C202E6577752D62616467655B646174612D733D224E6F7420456C696769';
wwv_flow_imp.g_varchar2_table(22) := '626C65225D2C202E6577752D62616467655B646174612D733D22416273656E74225D2C0A2E6577752D62616467655B646174612D733D2252656A6563746564225D2C202E6577752D62616467655B646174612D733D2243616E63656C6C6564225D207B20';
wwv_flow_imp.g_varchar2_table(23) := '6261636B67726F756E643A20234644453845383B20636F6C6F723A20234234323331383B207D0A2E6577752D62616467655B646174612D733D2245786375736564225D207B206261636B67726F756E643A20234536463046423B20636F6C6F723A202331';
wwv_flow_imp.g_varchar2_table(24) := '46354641383B207D0A0A2F2A20486967686C696768742073747564656E74732077686F2063616E6E6F742073697420746865206578616D202A2F0A2E612D4952522D7461626C652074723A686173282E6577752D62616467655B646174612D733D224E6F';
wwv_flow_imp.g_varchar2_table(25) := '7420456C696769626C65225D29207464207B206261636B67726F756E643A20234646463146313B207D0A2E612D4952522D7461626C652074723A686173282E6577752D62616467655B646174612D733D224E6F7420456C696769626C65225D292074643A';
wwv_flow_imp.g_varchar2_table(26) := '66697273742D6368696C64207B20626F782D736861646F773A20696E736574203470782030203020766172282D2D6577752D726564293B207D0A0A2F2A20417474656E64616E6365202520626172202A2F0A2E6577752D706374207B20646973706C6179';
wwv_flow_imp.g_varchar2_table(27) := '3A20666C65783B20616C69676E2D6974656D733A2063656E7465723B206761703A203870783B206D696E2D77696474683A2031353070783B207D0A2E6577752D7063742D747261636B207B20666C65783A20313B206865696768743A203870783B206261';
wwv_flow_imp.g_varchar2_table(28) := '636B67726F756E643A20234537454246303B20626F726465722D7261646975733A2039393970783B206F766572666C6F773A2068696464656E3B207D0A2E6577752D7063742D747261636B2069207B20646973706C61793A20626C6F636B3B2068656967';
wwv_flow_imp.g_varchar2_table(29) := '68743A20313030253B206D61782D77696474683A20313030253B206261636B67726F756E643A20766172282D2D6577752D677265656E293B20626F726465722D7261646975733A2039393970783B207D0A2E6577752D7063745B646174612D733D225761';
wwv_flow_imp.g_varchar2_table(30) := '726E696E67225D202E6577752D7063742D747261636B2069207B206261636B67726F756E643A20766172282D2D6577752D616D626572293B207D0A2E6577752D7063745B646174612D733D224174205269736B225D202E6577752D7063742D747261636B';
wwv_flow_imp.g_varchar2_table(31) := '2069207B206261636B67726F756E643A20766172282D2D6577752D726564293B207D0A2E6577752D7063742062207B20666F6E742D7765696768743A203630303B206D696E2D77696474683A20353670783B20746578742D616C69676E3A207269676874';
wwv_flow_imp.g_varchar2_table(32) := '3B207D0A0A2F2A2044617368626F617264204B5049206361726473202A2F0A2E6577752D6B706973207B20646973706C61793A20677269643B20677269642D74656D706C6174652D636F6C756D6E733A20726570656174286175746F2D6669742C206D69';
wwv_flow_imp.g_varchar2_table(33) := '6E6D61782832313070782C2031667229293B206761703A20313670783B206D617267696E3A203470782030203870783B207D0A2E6577752D6B7069207B0A20202D2D746F6E653A20766172282D2D6577752D6E617679293B0A2020646973706C61793A20';
wwv_flow_imp.g_varchar2_table(34) := '666C65783B20616C69676E2D6974656D733A2063656E7465723B206761703A20313470783B0A20206261636B67726F756E643A20234646464646463B20626F726465722D7261646975733A20313270783B2070616464696E673A20313870782032307078';
wwv_flow_imp.g_varchar2_table(35) := '3B0A2020626F726465722D6C6566743A2035707820736F6C696420766172282D2D746F6E65293B0A2020626F782D736861646F773A2030203170782033707820726762612831362C32342C34302C2E3038292C2030203170782032707820726762612831';
wwv_flow_imp.g_varchar2_table(36) := '362C32342C34302C2E3034293B0A7D0A2E6577752D6B70692D2D626C756520207B202D2D746F6E653A20766172282D2D6577752D626C7565293B207D0A2E6577752D6B70692D2D677265656E207B202D2D746F6E653A20766172282D2D6577752D677265';
wwv_flow_imp.g_varchar2_table(37) := '656E293B207D0A2E6577752D6B70692D2D7265642020207B202D2D746F6E653A20766172282D2D6577752D726564293B207D0A2E6577752D6B7069202E6661207B0A2020666F6E742D73697A653A20323270783B2077696474683A20343670783B206865';
wwv_flow_imp.g_varchar2_table(38) := '696768743A20343670783B20626F726465722D7261646975733A20313270783B0A2020646973706C61793A20666C65783B20616C69676E2D6974656D733A2063656E7465723B206A7573746966792D636F6E74656E743A2063656E7465723B0A20206261';
wwv_flow_imp.g_varchar2_table(39) := '636B67726F756E643A20636F6C6F722D6D697828696E20737267622C20766172282D2D746F6E6529203132252C207768697465293B20636F6C6F723A20766172282D2D746F6E65293B0A7D0A2E6577752D6B70692062207B20646973706C61793A20626C';
wwv_flow_imp.g_varchar2_table(40) := '6F636B3B20666F6E742D73697A653A20323670783B206C696E652D6865696768743A20312E31353B20636F6C6F723A20233144323933393B207D0A2E6577752D6B706920736D616C6C207B20636F6C6F723A20233636373038353B20666F6E742D73697A';
wwv_flow_imp.g_varchar2_table(41) := '653A20313370783B207D0A0A2F2A204C6F67696E2070616765202A2F0A2E742D50616765426F64792D2D6C6F67696E207B206261636B67726F756E643A206C696E6561722D6772616469656E74283133356465672C20233146334135462030252C202332';
wwv_flow_imp.g_varchar2_table(42) := '4234433745203630252C20234339413232372031343025293B207D0A2E742D50616765426F64792D2D6C6F67696E202E742D4C6F67696E2D726567696F6E207B20626F726465722D7261646975733A20313470783B20626F782D736861646F773A203020';
wwv_flow_imp.g_varchar2_table(43) := '323070782035307078207267626128302C302C302C2E3235293B207D0A2E742D50616765426F64792D2D6C6F67696E202E742D4C6F67696E2D7469746C65207B20636F6C6F723A20766172282D2D6577752D6E617679293B207D0A';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(18366995293964795986)
,p_file_name=>'ewu.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261129105203Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105203Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/ewu_min_css
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '3A726F6F74207B2D2D6577752D6E6176793A20233146334135463B2D2D6577752D6E6176792D323A20233242344337453B2D2D6577752D676F6C643A20234339413232373B2D2D6577752D677265656E3A20233245394535423B2D2D6577752D616D6265';
wwv_flow_imp.g_varchar2_table(2) := '723A20234530413130303B2D2D6577752D7265643A20234439324432303B2D2D6577752D626C75653A20233235363345423B2D2D75742D70616C657474652D7072696D6172793A20233146334135463B2D2D75742D70616C657474652D7072696D617279';
wwv_flow_imp.g_varchar2_table(3) := '2D636F6E74726173743A20234646464646463B2D2D75742D6865616465722D6261636B67726F756E642D636F6C6F723A20233146334135463B2D2D75742D6865616465722D746578742D636F6C6F723A20234646464646463B7D2E742D4865616465722D';
wwv_flow_imp.g_varchar2_table(4) := '6272616E64696E67207B206261636B67726F756E643A20766172282D2D6577752D6E617679293B20626F726465722D626F74746F6D3A2033707820736F6C696420766172282D2D6577752D676F6C64293B207D2E742D4865616465722D6C6F676F2C202E';
wwv_flow_imp.g_varchar2_table(5) := '742D4865616465722D6C6F676F20612C202E742D4865616465722D6C6F676F2D6C696E6B207B20636F6C6F723A20234646464646463B20666F6E742D7765696768743A203630303B206C65747465722D73706163696E673A202E3270783B207D2E742D48';
wwv_flow_imp.g_varchar2_table(6) := '65616465722D6E6176426172202E742D427574746F6E2C202E742D4865616465722D636F6E74726F6C73202E742D427574746F6E2C202E742D4865616465722D6E6176426172202E742D427574746F6E202E6661207B20636F6C6F723A20234646464646';
wwv_flow_imp.g_varchar2_table(7) := '463B207D2E742D427574746F6E2D2D686F74207B206261636B67726F756E642D636F6C6F723A20766172282D2D6577752D6E617679293B20626F726465722D636F6C6F723A20766172282D2D6577752D6E617679293B20636F6C6F723A20234646464646';
wwv_flow_imp.g_varchar2_table(8) := '463B207D2E742D427574746F6E2D2D686F743A686F7665722C202E742D427574746F6E2D2D686F743A666F637573207B206261636B67726F756E642D636F6C6F723A20766172282D2D6577752D6E6176792D32293B20626F726465722D636F6C6F723A20';
wwv_flow_imp.g_varchar2_table(9) := '766172282D2D6577752D6E6176792D32293B207D2E742D427574746F6E207B20626F726465722D7261646975733A203870783B207D2E742D526567696F6E2C202E742D4952522D726567696F6E207B20626F726465722D7261646975733A20313270783B';
wwv_flow_imp.g_varchar2_table(10) := '20626F782D736861646F773A2030203170782033707820726762612831362C32342C34302C2E3038292C2030203170782032707820726762612831362C32342C34302C2E3034293B207D2E742D526567696F6E2D686561646572207B20626F726465722D';
wwv_flow_imp.g_varchar2_table(11) := '746F702D6C6566742D7261646975733A20313270783B20626F726465722D746F702D72696768742D7261646975733A20313270783B207D2E742D526567696F6E2D7469746C65207B20636F6C6F723A20766172282D2D6577752D6E617679293B20666F6E';
wwv_flow_imp.g_varchar2_table(12) := '742D7765696768743A203630303B207D2E612D4952522D7461626C652074682C202E612D4952522D686561646572207B206261636B67726F756E643A20234632463546393B20636F6C6F723A20766172282D2D6577752D6E617679293B20666F6E742D77';
wwv_flow_imp.g_varchar2_table(13) := '65696768743A203630303B207D2E612D4952522D7461626C652074723A6E74682D6368696C64286576656E29207464207B206261636B67726F756E643A20234641464246443B207D2E612D4952522D7461626C652074723A686F766572207464207B2062';
wwv_flow_imp.g_varchar2_table(14) := '61636B67726F756E643A20234545463346413B207D2E6577752D6261646765207B646973706C61793A20696E6C696E652D626C6F636B3B2070616464696E673A2032707820313070783B20626F726465722D7261646975733A2039393970783B666F6E74';
wwv_flow_imp.g_varchar2_table(15) := '2D73697A653A20313270783B20666F6E742D7765696768743A203630303B206C696E652D6865696768743A20313870783B2077686974652D73706163653A206E6F777261703B6261636B67726F756E643A20234545463146353B20636F6C6F723A202333';
wwv_flow_imp.g_varchar2_table(16) := '34343035343B7D2E6577752D62616467655B646174612D733D22476F6F64225D2C202E6577752D62616467655B646174612D733D22456C696769626C65225D2C202E6577752D62616467655B646174612D733D2250726573656E74225D2C0A2E6577752D';
wwv_flow_imp.g_varchar2_table(17) := '62616467655B646174612D733D22417070726F766564225D2C202E6577752D62616467655B646174612D733D2248656C64225D207B206261636B67726F756E643A20234536463445413B20636F6C6F723A20233145374233343B207D2E6577752D626164';
wwv_flow_imp.g_varchar2_table(18) := '67655B646174612D733D225761726E696E67225D2C202E6577752D62616467655B646174612D733D224C617465225D2C202E6577752D62616467655B646174612D733D2250656E64696E67225D2C0A2E6577752D62616467655B646174612D733D224D61';
wwv_flow_imp.g_varchar2_table(19) := '6B657570225D207B206261636B67726F756E643A20234646463444363B20636F6C6F723A20233841363130303B207D2E6577752D62616467655B646174612D733D224174205269736B225D2C202E6577752D62616467655B646174612D733D224E6F7420';
wwv_flow_imp.g_varchar2_table(20) := '456C696769626C65225D2C202E6577752D62616467655B646174612D733D22416273656E74225D2C0A2E6577752D62616467655B646174612D733D2252656A6563746564225D2C202E6577752D62616467655B646174612D733D2243616E63656C6C6564';
wwv_flow_imp.g_varchar2_table(21) := '225D207B206261636B67726F756E643A20234644453845383B20636F6C6F723A20234234323331383B207D2E6577752D62616467655B646174612D733D2245786375736564225D207B206261636B67726F756E643A20234536463046423B20636F6C6F72';
wwv_flow_imp.g_varchar2_table(22) := '3A20233146354641383B207D2E612D4952522D7461626C652074723A686173282E6577752D62616467655B646174612D733D224E6F7420456C696769626C65225D29207464207B206261636B67726F756E643A20234646463146313B207D2E612D495252';
wwv_flow_imp.g_varchar2_table(23) := '2D7461626C652074723A686173282E6577752D62616467655B646174612D733D224E6F7420456C696769626C65225D292074643A66697273742D6368696C64207B20626F782D736861646F773A20696E736574203470782030203020766172282D2D6577';
wwv_flow_imp.g_varchar2_table(24) := '752D726564293B207D2E6577752D706374207B20646973706C61793A20666C65783B20616C69676E2D6974656D733A2063656E7465723B206761703A203870783B206D696E2D77696474683A2031353070783B207D2E6577752D7063742D747261636B20';
wwv_flow_imp.g_varchar2_table(25) := '7B20666C65783A20313B206865696768743A203870783B206261636B67726F756E643A20234537454246303B20626F726465722D7261646975733A2039393970783B206F766572666C6F773A2068696464656E3B207D2E6577752D7063742D747261636B';
wwv_flow_imp.g_varchar2_table(26) := '2069207B20646973706C61793A20626C6F636B3B206865696768743A20313030253B206D61782D77696474683A20313030253B206261636B67726F756E643A20766172282D2D6577752D677265656E293B20626F726465722D7261646975733A20393939';
wwv_flow_imp.g_varchar2_table(27) := '70783B207D2E6577752D7063745B646174612D733D225761726E696E67225D202E6577752D7063742D747261636B2069207B206261636B67726F756E643A20766172282D2D6577752D616D626572293B207D2E6577752D7063745B646174612D733D2241';
wwv_flow_imp.g_varchar2_table(28) := '74205269736B225D202E6577752D7063742D747261636B2069207B206261636B67726F756E643A20766172282D2D6577752D726564293B207D2E6577752D7063742062207B20666F6E742D7765696768743A203630303B206D696E2D77696474683A2035';
wwv_flow_imp.g_varchar2_table(29) := '3670783B20746578742D616C69676E3A2072696768743B207D2E6577752D6B706973207B20646973706C61793A20677269643B20677269642D74656D706C6174652D636F6C756D6E733A20726570656174286175746F2D6669742C206D696E6D61782832';
wwv_flow_imp.g_varchar2_table(30) := '313070782C2031667229293B206761703A20313670783B206D617267696E3A203470782030203870783B207D2E6577752D6B7069207B2D2D746F6E653A20766172282D2D6577752D6E617679293B646973706C61793A20666C65783B20616C69676E2D69';
wwv_flow_imp.g_varchar2_table(31) := '74656D733A2063656E7465723B206761703A20313470783B6261636B67726F756E643A20234646464646463B20626F726465722D7261646975733A20313270783B2070616464696E673A203138707820323070783B626F726465722D6C6566743A203570';
wwv_flow_imp.g_varchar2_table(32) := '7820736F6C696420766172282D2D746F6E65293B626F782D736861646F773A2030203170782033707820726762612831362C32342C34302C2E3038292C2030203170782032707820726762612831362C32342C34302C2E3034293B7D2E6577752D6B7069';
wwv_flow_imp.g_varchar2_table(33) := '2D2D626C756520207B202D2D746F6E653A20766172282D2D6577752D626C7565293B207D2E6577752D6B70692D2D677265656E207B202D2D746F6E653A20766172282D2D6577752D677265656E293B207D2E6577752D6B70692D2D7265642020207B202D';
wwv_flow_imp.g_varchar2_table(34) := '2D746F6E653A20766172282D2D6577752D726564293B207D2E6577752D6B7069202E6661207B666F6E742D73697A653A20323270783B2077696474683A20343670783B206865696768743A20343670783B20626F726465722D7261646975733A20313270';
wwv_flow_imp.g_varchar2_table(35) := '783B646973706C61793A20666C65783B20616C69676E2D6974656D733A2063656E7465723B206A7573746966792D636F6E74656E743A2063656E7465723B6261636B67726F756E643A20636F6C6F722D6D697828696E20737267622C20766172282D2D74';
wwv_flow_imp.g_varchar2_table(36) := '6F6E6529203132252C207768697465293B20636F6C6F723A20766172282D2D746F6E65293B7D2E6577752D6B70692062207B20646973706C61793A20626C6F636B3B20666F6E742D73697A653A20323670783B206C696E652D6865696768743A20312E31';
wwv_flow_imp.g_varchar2_table(37) := '353B20636F6C6F723A20233144323933393B207D2E6577752D6B706920736D616C6C207B20636F6C6F723A20233636373038353B20666F6E742D73697A653A20313370783B207D2E742D50616765426F64792D2D6C6F67696E207B206261636B67726F75';
wwv_flow_imp.g_varchar2_table(38) := '6E643A206C696E6561722D6772616469656E74283133356465672C20233146334135462030252C2023324234433745203630252C20234339413232372031343025293B207D2E742D50616765426F64792D2D6C6F67696E202E742D4C6F67696E2D726567';
wwv_flow_imp.g_varchar2_table(39) := '696F6E207B20626F726465722D7261646975733A20313470783B20626F782D736861646F773A203020323070782035307078207267626128302C302C302C2E3235293B207D2E742D50616765426F64792D2D6C6F67696E202E742D4C6F67696E2D746974';
wwv_flow_imp.g_varchar2_table(40) := '6C65207B20636F6C6F723A20766172282D2D6577752D6E617679293B207D';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(18366995468846795987)
,p_file_name=>'ewu.min.css'
,p_mime_type=>'text/css'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261129105126Z')
,p_updated_on=>wwv_flow_imp.dz('20261129105203Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800000D74494441547801EC9D5D6F1C5719C7CF389BC4490D04929486586AA2608722684D03B9A0426D91400235850BC46DEA225EC40D1F00A138427C054441D48DD42B';
wwv_flow_imp.g_varchar2_table(2) := 'C40524D00B2A35ED4522149A908642899D2641380941796BEBA68E637B7A7E67F744EBF5AE7767CE99999D338FB5CFCEEECC99F3F27F7EFB9C67DE9201257FA280830202908378B2AB52029050E0A48000E4249FEC2C0009034E0A08404EF2C9CE029030';
wwv_flow_imp.g_varchar2_table(3) := 'E0A4406A809C5A959D835140000AC695C50C44002A46F7605A1580827165310311808AD13D985605A0605C59CC4004A062740FA6D5FC01EA22DDDE43339B1F39F4F62836F6FCB92F3F3C39BDCFDAD8E4D4335531C6CCF831B4C0D0A68B7CB96F2E1CA0B1';
wwv_flow_imp.g_varchar2_table(4) := 'C9B7768C4D4E4F683BAA2D9E5FFAE05AB4B4741653517C4C77F0B035A5A2C9AA186366FC185A60683336397541DBE4585DB32754C17FBA9FF9F7400FFE89B1C929448895AA5DD03D38A0AD7031741F4AF08A7628153DA3944233FDA39B02288C757A75BE';
wwv_flow_imp.g_varchar2_table(5) := 'AF813C9B1B33BF9A298039AAEA2228F973552002284CFF2081697AC2B5C624FBE702501D9C691D6DF8D530E0245D94B2BD2B60B43D3066A6B97C40CA1CA0B1C9691D6D00A77719A4A4AB0216A4EC21CA0CA046720C3C92DBB8F2907EFF46347A4B4F71E9';
wwv_flow_imp.g_varchar2_table(6) := '2B596DCF4C00D2514743639263BD5CADF924DBA46C3A0588466B48B63349B2BD0344E4D10325F2E885BCFA430120523A1AF98F44DE0152AAA6CFD5F4876CD28B660580688DF71FF6407313AE9FF5D4450765DA721532B3FD237DD276CAEB0FDC1B401A1E';
wwv_flow_imp.g_varchar2_table(7) := 'CE3F083C9939DF57C591B91CE4AB366F002915EFF7D529A92773050EF86AC10B4063FA22A752CCB14AFE4AA140C454E6E5A8CC0B405A336F44EBBA7CBFA4BEF60A78F1993340127DDA7BA7FFD71285A69D73566780948A24F751A5FD738E421E0052CE14';
wwv_flow_imp.g_varchar2_table(8) := '2BF92B4881D8F912871340F5E9ABA0B14BB31E14709FC69C00F23002A9A278059C661057801E2F7EFCD20347059C7CE80A9013BD8E03CF7CF76A34E09607390224270FCB0F59B4C3E5698FD400F19849F9C59311A0C01D756733CB34961AA06831DE92A6';
wwv_flow_imp.g_varchar2_table(9) := '41D9272C05520314960CD51E8D4B301080AACD8EF3E85303B414C5A9E74DE75E4B055E1570F1656A80069400D4D18B15DA901AA010358A17EEAA85D95BEAEEADFFABF96B97D49DFF5D30C667D6B12DC471BB0403014813011CC0F2C1CC590DCE8C016861';
wwv_flow_imp.g_varchar2_table(10) := 'F6A65A9C7BDF189F29337F6D46CDCD4C19A8428549CB91E8557A8070E4BC8E16448F4423D78581E2F6C5370D30C032BCF963EAC75F7B54FDF6D9AF1AFBFB4F9F562FFDE41BC658C7B62FEEDC6AA09A6FC0441DBAAA442FFA3AAFFB4CDF13EDD887854B0F';
wwv_flow_imp.g_varchar2_table(11) := '50BC30AFA79D9B262AF4EACC584F5544125B1E3000E5C88F1E57DFDF3BAC1EDD36640C7F6D1B5AAB30D6B1EDB9EFEE3140B1CF926E9B3AA88B3A29DFCD96745423D211D5F8DCAD7CBF6F2F3D406B37DDAF30EB4C1CBA9AE8380D07527EEFC87603036000';
wwv_flow_imp.g_varchar2_table(12) := 'C96AFB356FA32CFB009D05892970B5B6018C32733AAFA22EFABC6ECB763E96DA4A0F10EAE38C0DC3BBD5406D9D998E3A4504A60CEBC09F7FE73145340106EA4863EC0B4816A2C54602DEAE2EA0659AA48F830FEC34D0B72B57B675410084E8516DAD5ADF';
wwv_flow_imp.g_varchar2_table(13) := '700CD125D6D30BEBAD1179E675DE429E433EF3D46E7FA7B180886844BB442140B5EDB2A46D96803E383CAA0606EFE36B1B2BDFAA6000427A20C2491B777C6E999362729EC6D471F05B7BEEE537ECE3CBB6E95C0988A86F419F06B0D0F01D60E8137DE37B';
wwv_flow_imp.g_varchar2_table(14) := '481614409D1C43E4611B91876498CF59181031351289E6F55156166DF45B9DC103C49442EE41C2DC2B3CA7AECCAADF9C98513FFCDD49B34CE234A6469B135501A24A00040024CC2C5733A0F9C22F0EABEF3DFF8AFAE5CBA7D489E94BEAF2ADDBABEDD276';
wwv_flow_imp.g_varchar2_table(15) := 'DB539FFDA459DF3C8D991501BE050D10D1079F111158AE66441BA0A10CE5314E241EF8FA28AB125995A6B2A001E2B01ACF7394C4B293010FD1C61EA1511EEB54BE97F57BB67FD4140B3D0A050B108E2399FDF6973E631CD9E98D690B78C8913813DD6B9E';
wwv_flow_imp.g_varchar2_table(16) := 'D4A93EBB9E28449DF481BED8F5192D0BAB365C80F4A13BAAEE79B0F3F99E2BB3774DAE43B9896F3ECCC2ABED7BA4FEE02749BCD78AFBA8B27001D2D79CD0D94E257C6EB55F1FE7DF3C57E6022A11A375BBEB77DBB6442057250BD8DF3A6D35305E3F7FC5';
wwv_flow_imp.g_varchar2_table(17) := 'F4CC35DF3195B479B36D7322B3CDE62056051B81F00E4931CB4E3673FD9D4E9BBCADEFD6076F0D155451A900E21A1357B4DB998D3856479257FBB9DD92FC87F5DD926CCAF8362252BB31B0CE9E7AF0DD6656F5950AA0585F2025216DB5B89130271589E8';
wwv_flow_imp.g_varchar2_table(18) := 'F0A94D1B93EE96B87C2BCC71877130AE38E5581277CAD30EA50268EDA6FB1517255B6DB0CD156E6E9B584DA36DFAE22787ED59E53FCD6DB7F6C55E5C6D1D07DFF3BE47A8B99F693E970AA02403E4CA7C1E394EB73ED107FAD2AD5C59B7070B907588CD75';
wwv_flow_imp.g_varchar2_table(19) := 'ECF73C97B6EDA8B62ECF66736D2B5880982650F2E4A577591462B66DDB97423A9171A3C102541BFAB891EEC81B17CDB28837DBF69A80EE406CD5315880C83B70DCE51BB3AD63CEED3BD7D8688CBEB00CD182050867317590C4FEE9EC75BEE66AB64D1B09';
wwv_flow_imp.g_varchar2_table(20) := '736D3CC7C68206C83AEFB9A36FE62869BDA99FFDFE98F9C0A907F321B4B7C678820688A963DD966145143AF897A9C690B35FD8B680873E64DF62712D040D10B2920771228F0BA7DCEBCCBA2C8D36FEF0B77F9B67D40028CBB6FAA1EEE001220270769728';
wwv_flow_imp.g_varchar2_table(21) := '74E08F27953D379385F8D4CDFDD4D44D9B2C43B7E000E2A22A1725595AE7914C130D80E8072F1ECF0422E09978E98C6992699336CD17FD465F785AB66C174A75D7BBBE8201888B903C46C3A3CB5C946C1D39006116A2D6EDAEDF8187C37612F7DAD0A615';
wwv_flow_imp.g_varchar2_table(22) := 'D571411580B0151B4BBC220880F8851375F8172FC87778F6BC390258FF00100644FB7EF59A5DEDBCB437E5936FB59BBAE84BEBB3FBF4D9B9E13EA8A0F400718F1051875F38700CB6B932DFAC734D9FA1C6D140C40DF5CDDBD27CA60E220F75F26C7EA73A';
wwv_flow_imp.g_varchar2_table(23) := 'C8C5D84E1FE92BD1328468941CA04E0A15B43E5E9837473C441D9CD3AD1B38921C8572874FBDCDC2C9ECB364BDB64D39A211FD884B76EF4F3BA14A0F100EE916755A078EF3D88F28C46177EBF65EBF379F6D669AEA753FDA271AB59BEE7AADA35FCA951E';
wwv_flow_imp.g_varchar2_table(24) := 'A0B44232E5B0EF917F5C6691CA4EFEA77E8924093CA91AEAE39D2A0B90BD47E7F2ADF752BBC7EE6B614C5D518977AC30406BBDB98D29C95B6525ABA8B20095CC4F7DDB5D0148BB8664388D1579AF91EE765FBC7204A82FC6BBA2139CC3E1D68B34C651DC';
wwv_flow_imp.g_varchar2_table(25) := '8A0A2BB6A2F2006D1C5CAFF63EB42B95DD37F4918AE1B272B8029006687478AB4A631B6AD14A452BB6A6F20055CCDFDE872B007997B45A150A40D5F2B7F7D1561A206EFDB83D77475DBEF16E2ABB313BE7DD2165ABB00C0065A629679001E89593FF5269';
wwv_flow_imp.g_varchar2_table(26) := '8CDB32AA7C1903C7541A207B11F4134383EAC107B626327B086FAFA9216615ADD20071739975FA573EBF4B2531BB1FB785D8CF555C561A20A630A620729973577BFFE7EEFE7BF59A7A7FF63D0580D4514570EC982B0D1022D8BB13A7CED7FFC556D675B3';
wwv_flow_imp.g_varchar2_table(27) := 'D7CF5F35456A6D6E9E371B2AF4567980882049A25073F4B1395485785931D4CA038422360A9D993AAF6EBED3F906B30BD76FABD7CE9C63173D7DAD7C74C76CA8D85BD000F5EA4BA210C93087F47F3EF14FF5E2CB7F6D6BC74EB57F70B0D776422C270035';
wwv_flow_imp.g_varchar2_table(28) := 'BC0A4044A25AE3B11FA6B556A30C4F7FD424F769A8A6546A80965454BFA3FC5E55E5FF00183C29C11313ED0C8024EF59EEE7D4002DAF46BE9559019760901AA08138BC085466085CFAEEE2CBD400B97458F60D4781D400C56BA26BE1C850ED91B8F83235';
wwv_flow_imp.g_varchar2_table(29) := '40414B2E83EB5981D400AD57EB833B0AEB59B5C00ABAF832354027F60F0B408180E4E2CBD40035B47BB5B194456915885F70E9BA2B40FEFE992F9751C8BE2E0A38F9D0152089402EAEEB8B7D179D7CE808D04271FF93495F885FFE4E9C1E7FC8C9874E00';
wwv_flow_imp.g_varchar2_table(30) := '351A7722B8FC2E681E41D93EBBE53F8CD609202AD076509BBC4AA94074C8B5DBCE009D1E1F210261AE7D91FD735520BED8F09D53ABCE00D55B8F9D49AED723EF392AE065E6F00410997CEC948CE5289C34A515383D3EEA74FE4757615E5E006A24D35E88';
wwv_flow_imp.g_varchar2_table(31) := '36BD92B7AC15F0E62B2F0031DA3AD1B117AAA94F2C33055ED5B9CF84AFDABD0154EFD022644B425D1723C97B4E654DE2FCA4CFC6BC02549FCA16C67D7650EAF2A940E4DD375E0162A8758862EF1DA56E3127059ED45397F7D9C13B400CB19E0F2DEC542A';
wwv_flow_imp.g_varchar2_table(32) := '9623330429D48C0F3281876165021015D723D122F32D7911ABC4F2574027CCA33BB3883C76289901440340A43B4FC6AF2132BF04568B65AE80D1FAA0D69E1F70A6AD650A90EDB91E88868868647223EFF3B06D4796161C1375B4E6D92B920B400CA31E8D';
wwv_flow_imp.g_varchar2_table(33) := '465FD030E95F858084263EAC5E07E0C4E33AF764BACA059C7ABB0E8F36DB0AD22CF5401B209168AB0650B19C84EC49CC980313A2B84E0B14C971A4F5D4E0F8B934D153179A0AE516819ADABCF7B11E954648F43450A3FA173412AD1BD8B0251E18D88DA9';
wwv_flow_imp.g_varchar2_table(34) := '387A0C5B52EA697D44A74F0D10B9C237C66B8DF1A305A6A377039611C099D0DF01E99E9E457C2814A07603E6098137F6EF9AC24E3FFBE9E3D899F19123FA5706649530C66B8DF1A305D64EAFA2D7F51D40450B22ED275340004AA697946E5140006A1144';
wwv_flow_imp.g_varchar2_table(35) := 'BE265340004AA65738A53D8D4400F2246455AB1180AAEA794FE316803C0959D56A04A0AA7ADED3B805204F4256B51A01A8AA9EF7346E01C89390D5A966F94805A0E57AC8B7840A0840090593E2CB15F8100000FFFF4A581F71000000064944415403003B';
wwv_flow_imp.g_varchar2_table(36) := '4CC27BD6D37D120000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16591147254514747861)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5DED8F5D45199F964B2965110A04BB6595F28E40145ADA34186322A04809AD869098F0C188148246F9E607A385207F80898A20E8178CC644';
wwv_flow_imp.g_varchar2_table(2) := '2365A96F4862220A94B6588142D11665BBB79616FAB27DBBDDEE7A7E77EFCC7DF6DC9773CEBD73CE9D39F36B3A3B7366E63CF33CBF677EF372DEEEDC6B7FF6F634033108B50FCC55FC47040246800408D8F9345D291280BD2068044880A0DD4FE3032600';
wwv_flow_imp.g_varchar2_table(3) := '9D4F04B804621F081C01CE00817780D0CD270142EF0181DB4F0204DE0142379F0408B107D06683000960A060224404488010BD4E9B0D0224808182891011200142F43A6D36089000060A264240206E2309104784C74121400204E56E1A1B4780048823C2';
wwv_flow_imp.g_varchar2_table(4) := 'E3A01020018272378D8D234002C411E1715008044480A0FC4A6353224002A4048AD5CA890009504EBFD2AA94089000298162B57222400294D3AFB42A250224404AA0BCAE46E53B224002748486052120400284E065DAD8110112A023342C080101122004';
wwv_flow_imp.g_varchar2_table(5) := '2FD3C68E0890001DA16141191048B28104484288E5A546800428B57B695C1202244012422C2F35022440A9DD4BE39210200192106279A9112831014AED371A67090112C0129014E3270224809F7EA3D6961020012C0149317E224002F8E9376A6D090112';
wwv_flow_imp.g_varchar2_table(6) := 'C012904E89A132A91120015243C58A6544800428A35769536A044880D450B16219112001CAE855DA941A0112203554ACE8030259752401B222D643FDE9C9136A7262BF3AB17F4F3D1CDFBD53211C79E735756C6C7B3DE0B8B67757BD1EEAF6D00C4FE901';
wwv_flow_imp.g_varchar2_table(7) := '0112A007D0D29C824E8F0E8F8E7D74EC2D55DB3B56EFFCC83B79ECB042809CA9C99A42C0F1E4C407F57AA80B62E05C9001B25097C13E022480654CD1C1D171D1E99146C7EEA5094D0A9001B24008C8EB4516CFE98C40100440C7C148DA1986FE4BA6A251';
wwv_flow_imp.g_varchar2_table(8) := '5D77D2769D7EF5B54BD417565EAD1EFEE24AF5BD3B3FA5367CE316B5E1815BD5966FDFAE9EBCFB26F5E4573EA3BEF6B9E5EAFE1B3FA1565C76815A7CD60225FF8110B0036DE46D0BDA4190ED97355D7A02A0B3C0991849D1796C2F27200F23FEB1685D8F';
wwv_flow_imp.g_varchar2_table(9) := '4E2A3BCAEA6597D63B3C3AFA83AB3EAEBE7BE325EAB68F9DAF565DB6500D9F394F0D9F51A9575FBA68815A3A3CA4BE7AFDB0BA67E585EAB13B97A967BF7E937AF88E4FB690016D685B40BABA004B7F600B30025E3A5812EDAC981211A03DC6732BA79A02';
wwv_flow_imp.g_varchar2_table(10) := '741E745638D764F691A8459B562C4FE4883FB732AFDEE931B23F78CB55F50EAF3B7AD6A66EBBE2DC2619A29963E4DCB38C08D802D2410793D9470298C016C8D5624E997F864E96362E3F0122279E7AF6F9C68170309C8D910E239E29C890C079201236AD';
wwv_flow_imp.g_varchar2_table(11) := 'F2B4FB6F5EAA367DEB967AA797F936D298399EB9EFD3F565945C1E41071BB60013A927309B1B6127F3CA982E3D01E03438F3F4912B941CD1400474E2B8E351BF5B40E7C7482947FD35CBAF541BBEF97975CF8A916EA75A29C332EA892FCF10410BD4B640';
wwv_flow_imp.g_varchar2_table(12) := '379D9726C6F2306E0B300256C02C8D0CDFEB04410038694EB4149A77DE88928E45C701014004D4490A5873A3C3C87AD8BCAEFBECE56A78A8B9D492E579A4D11688804DB39E0D600BEC803D69DA44DD5A746956D60536A72DBA48012B995FE67430048013';
wwv_flow_imp.g_varchar2_table(13) := 'E1583819231CD6EAC843C0685E8BD6F348770A182DB1E6D6E5588FA3F32F8D36AF3AAFE8189BE687EFB8414117B40D129C6CDC70C371A7005B61B32E0716F3A38E0F6C745E28715004D04E051130D2A5753846FE9A182DD1E11E5AB3BC7EE546CB1C548C';
wwv_flow_imp.g_varchar2_table(14) := '2B488FDFD54A02E89C462760307FE47215C27ABF1D1E411200408004703E66032C8DE69D7701B25B02D6D572E4C7357A6C46D1F15A2A0F2863385A7E41A78F9C7F6E5D03CC04B5684683EEF58CD81FD80D9B613BD2B1E2A00E832580F6328850193A5B1F';
wwv_flow_imp.g_varchar2_table(15) := 'B6C4B5D8C88F6BF42D951CC978EC4B2B662D87B0CE6FA79AB61971BBF290F28227403767634329D7CA0FAD5ED6ADFAC0CB301360692637C6B5682618B8620E2B400274700ED6D020802EC635FE416E78B51E4931966678E442D7C37D026CE0F531E3D908';
wwv_flow_imp.g_varchar2_table(16) := '9000B3F13047B2F363DD6FEB1AFFE8B63DEAA13F6E57B7FFE405B5EA07CFA9B5BF785955274E98766D24707508F726B4ACC9FD7B74B27471BF0691006D10C488A9973E584EF4BBEEDFBCFB88BAEFD75BD5758FAC57DFF9CD8BEAB71BDF54EFEED9A7C60F';
wwv_flow_imp.g_varchar2_table(17) := '1C511B77EC569B761D6CA3457F59B83701DD21059B62CC684833CC468004988D47FDE8E4C407F5187FD6ACB812514F01233B3AFEDD4F3EA75E7AF39DB632965FBC48E1999FB6857D66CAA510F702EDC1240162B8C447FF5E973E9BAB13EAD6EFFFAEA5E3';
wwv_flow_imp.g_varchar2_table(18) := 'AFBE7649FD6139FD38F4E3D1959B980AD60EB114E22CD01D4E122086CFACD1FFFACB62A5E90ED1F9EFFEE9F3B32A6334DEF0C0AD0A8F45E3C136F938F4AC8A960FE40CC659A0155C12406022477F64E3D97CC45942BCF3E3AE311E99C0B33BBD3E169DA5';
wwv_flow_imp.g_varchar2_table(19) := 'FD78DDDBAEFAB079B9867B81383A4A794C8056636CE6E0CDACACF2B0E697233FD6F7B8433BC8CBA7B837B0FCD2C5C614BDB9371981274800D101E49592399579A2245DF2C10D5B4D458CFC79AEEF4D432912CB2F1936B5A48D2633E00409209C8F9B46FA';
wwv_flow_imp.g_varchar2_table(20) := '101B489D4E133FF14A55BDFCF62E53D5A5BBC67805532BD6E9F9205D1E5A4C02343C8EF57F2369D6CCFA384DBC7ECB0E530DCFE90F72D963141109F9A01C678126302440038BE9C95A23A5D49A8C577FC60F1DAFDFD882005C76CC3A7BE0BCBCC3F5D1FD';
wwv_flow_imp.g_varchar2_table(21) := '06DD06F7011A096E820D12D393CDC71186170E99FC3489675FDF6DAA65258F39314BA287BACB3E7A8E394BDA6A32034D700668387E5ACC008B3F745A23375DB471E7FF4CC56517CE3C936F321C49E06A905645DAAAF3428D498086E7A7C50CA0E6A487A5';
wwv_flow_imp.g_varchar2_table(22) := '7A78B2FE3C4F438C136F89695D18272390DED3C9B24A53438E9689464D4F9B2AB8F4690E1C4B0C9FD99CD56691DD313D8B56C77B02E0EA0DBEB29C14F0ED9C13291F0BEE95008BCFC9B67728D2D9696DCA03CF22EDCCDA96F704A8895716BB198FC700F0';
wwv_flow_imp.g_varchar2_table(23) := 'C5844E7550DEA9AC5B7E75A279F568CE29C57D1AA59B4E4965DD6CB58567920EBD96DB3ECF7B02A47DA91B9FFEA8882FC4C58144B9CEAB66784105D7FB575E7D69FD5DDCB5375CAC45381763AF9246295B78A669CB853AA520C08225D7A8A4307FE472D5';
wwv_flow_imp.g_varchar2_table(24) := 'EDE5F7592F888B757D1A273DBAE62A35E8677E12F59C9A3255F0F53773104B80004958A23C09CF9858670FBD27401EC856C5B2260FF98390899B75BADD5E9E73D2E7962D26011A1E959D62FCE0F1466E79A2EAA1E65EA53C56F56F0909D0C0502E81AA07';
wwv_flow_imp.g_varchar2_table(25) := '8E3672CB13499BA4ADE5B1B0374B3C22406F06A63D4BCE00BBDEB7FF927A5A3D72AB3775D28896B69ACC40132440C3F1F2873436BDF35E23B73CD18FFFB2CD18236D35998126488086E3F171587D29746CDF0155A635F3F8A1E3F55FA26C981AEC8770B5';
wwv_flow_imp.g_varchar2_table(26) := 'FD322601041A20813E1CDD569E8F49C9A7552B430BB5898C230448800804FDBF32D4FC48EEC67F8FEB6CEFE3F5AF36BF49246DF4DE300B0690000244B939C417DBAAAE5C3A143A664DC2062CE9F4797296D37921C72480F03E2E0FCABBA4A3AF5745A99F';
wwv_flow_imp.g_varchar2_table(27) := '49694385CB9F162792003148F02880CEC295936A86E782F479AEC4D0FD477FFE875187A3BF81C224480003C54C029D44CF02786A72F4357FF7028FFDF5ED19A3A2BFB0A922F6385116FF470890001108F1FFF8F9209D871114EB687DEC4B0C9D9FDEF42F';
wwv_flow_imp.g_varchar2_table(28) := 'A3AE9CD94C2613FC325CBB3E80BD4045AC97D78DBEAAD23E4EDC4EDE20F2EEFDE546D32C6CC1CC66323C4AE4AD2A67800E08CB111357849EDDE6CFDD617CA40BBF3FA04D93B6E83CC6330890003338B4FCC52C2097428F469B492C2B5A2A3A96818FF3FE';
wwv_flow_imp.g_varchar2_table(29) := 'F00FCDD11F9D1FB638A6A633EA90005D5C818D2302AA6043BCF6E77F57B8B28263170374931FE7C5A31D20808BBABAA253F004C01712F022783B8760E4C42C808E8472DC505AFBD4DF9C24013A3F7E90037A2240E74EBF7D8C72D8CC4F2406FE65387C25';
wwv_flow_imp.g_varchar2_table(30) := 'E2E8D85B0A2F82D73AFC9C284870DAA28BD067EAC14512A0F3CB2F53435174FE4E1B5FD85ADB3BA6F003E0C000F5430D0ECF00F9B904A37E96CFA48004A78F5C61140209D63DB345B97265089D5F7E997A7E44D84E9DDF18D1488000C0029834B2828A82';
wwv_flow_imp.g_varchar2_table(31) := '23001C8E511F6B7AED69ACF33162EAE376314880E5902EC395A175EB370F9C04F7FE6AD3ACCFB2A7E9FCD81720685B80C5F1DD3B15B0D179A1C4C11000235C3B27A323C8254E37C757A23BA971128CFEB3F99B00DDCECDA3AC97CE0F3D4066D88D806304';
wwv_flow_imp.g_varchar2_table(32) := '900004086D36088200D8F061D4979F05C72611CB1AD909D01192024820CFC19D625C774F3ACF7639DA94CB1E1033EDB247EB023B800166409D0722B41B287479D9E2D21300573AB0E1938E83E3F15D1B8C84323F6D1AE723E8FA4FBFB2BDD0A510F61EF1';
wwv_flow_imp.g_varchar2_table(33) := '6BFD20A6D6274B0C0C401E690F4880D900D86591E563DDD213203EEA638D2C9DDDABD32A430B951E39B129B6BA144A504AB68599AC5F7B4002C8C06C0079BAF929F9C56C9D59B2B8F404404785731130EA675D2674F2B7EE34BABCFEE8F4E1497D986B8C';
wwv_flow_imp.g_varchar2_table(34) := 'B67403499B775D2F4D0C9BB01FD2334225DAF3A439CFE73AA527009C8ACE8F60DB5120939E05A6266BAA7AF098ED265AE48DE7FC823BF042C7CF03AF16631CC8283D01F2C61824D06D8CBED1FCA5189D673BE60BEE76112501FAC453CF0010B36BDF7E44';
wwv_flow_imp.g_varchar2_table(35) := 'B98657FEBBD7C897E433994C64428004C804576B65F922FDF8FB13AD152CE7C83624F92C3733307145374C0258447CBC806F8AE28A935619EB759D66DC1B0224406FB899B36427C446D81430E105022480176EA29279214002E4852CE57A810009E0859B';
wwv_flow_imp.g_varchar2_table(36) := 'A8645E08384480BC4C2C56EE758FAC57798662AD297F6B2440F97D4C0BBB20400274018745E5478004B0ECE3BB6E5EA9F20C96D50D5E1C09107C17081B0012C005FF5387812140020C0C7A36EC020224800B5EA00E034380041818F46CD80504480017BC';
wwv_flow_imp.g_varchar2_table(37) := '401D068600096019FAC327A62D4B2CB7B8415B470258F080FC92C2C913350B12DB8B3878E4B829906D9A4C26322340026486ACF504F94EC0FA17B6A8A7FEF4622E01B275EBB24D9DC7383B02244076CC5ACE90AF45B614E694318836733265A06249000B';
wwv_flow_imp.g_varchar2_table(38) := 'F0E3332216C46412C117E233C1D5B13209D0119AF405F1D178D58AABAD3F0F049952A341904EB65F96F4000950160895C27ABC32B450E97F5B778CE9A4B558CA946D596B205041248025C7CB2FA9BDBBF780FAE0C0214B92555D16646A8195003E59A86D';
wwv_flow_imp.g_varchar2_table(39) := 'CD3B26012C218C59407EA7478ED8FD36216555A29986EBFF7E116D9E4F0234B1E83B858FCA6A2118B16DCC029001595A6E85A3BF86C24A4C0258817146481EB30047FF196CF3FA4B02584636D52C90B24D8EFE2981EAA31A09D00778ED4E6D370BF4FA7C';
wwv_flow_imp.g_varchar2_table(40) := 'D04BDBDF354D54B8F63758D84C900036D16CC88ACF029BDFDCA1C6DF3FD8284D8E76EE3BA27EBFF10DB5777FF39C0AD7FEC9C0F5508304E801B4A453300BC8CBA2FFD9FD9E7A7ED31BA99F0F7A61F3D6599D1FB278E52709F5DECA4980DE704B3CAB122D';
wwv_flow_imp.g_varchar2_table(41) := '59D071132B2654B02527A199608B49809C5CAF6701FC281F3A7196C7975117F71470AECDDF00CBC9D44C625DAB4C02E4EC112C5DD089F1037D0B965CA3D204D4C58FD5E1DC9CD50B5E3C09107C17081B0012206CFF076F3D09107C17081B0012206CFF07';
wwv_flow_imp.g_varchar2_table(42) := '6F7D8104081E6B02E020022480834EA14AC52140021487355B72100112C041A750A5E210206F7C12430000015449444154018AC39A2D39880009508453D886B3089000CEBA868A158100095004CA6CC359044800675D43C58A408004280265B6E12C0224';
wwv_flow_imp.g_varchar2_table(43) := '80B3AE298762AE5B4102B8EE21EA972B022440AEF052B8EB089000AE7B88FAE58A0009902BBC14EE3A022480EB1EA27EB92290230172D59BC28980150448002B305288AF089000BE7A8E7A5B418004B0022385F88A0009E0ABE7A8B7150448002B30C684';
wwv_flow_imp.g_varchar2_table(44) := 'F0D01B0448006F5C4545F3408004C80355CAF4060112C01B5751D13C102001F2409532BD418004F0C6557E28EA9B9624806F1EA3BE56112001ACC24961BE214002F8E631EA6B150112C02A9C14E61B0224806F1EA3BE5611B04800AB7A51181128040112';
wwv_flow_imp.g_varchar2_table(45) := 'A01098D988AB089000AE7A867A158200095008CC6CC455044800573D43BD0A418004B0013365788B0009E0ADEBA8B80D0448001B285286B7089000DEBA8E8ADB408004B0812265788B0009E0ADEBDC50DC772DFE0F0000FFFF893192C700000006494441';
wwv_flow_imp.g_varchar2_table(46) := '5403006F3CD4AA2B01DA220000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16591147585939747861)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC5DFD931CC579EE3DAD6409044846C8FA388A53844EC226F8228142257161622726860492B85CE51F125088E3144925F92D3F248E449CFC01';
wwv_flow_imp.g_varchar2_table(2) := 'A94A11649B1C2EBB2A55542A716C09BB42CC473971611409541608DD057431928E6001C23A8438DDDDA69F99EDD9DEB9B9DDD9DD99FE987EAEAEB77B7AFAE37D9F77FAE9B77B66678704FF8800110816011240B0A6A7E24440081200AF02221030022480';
wwv_flow_imp.g_varchar2_table(3) := '808D4FD5C34600DA9300800203110814011240A086A7DA4400089000800203110814011240A086A7DA6123A0B42701282418138100112001046874AA4C0414022400850463221020022480008D4E95C34640D79E04A0A3C13411080C0112406006A7BA44';
wwv_flow_imp.g_varchar2_table(4) := '40478004A0A3C13411080C0112406006A7BA612390D69E04904684C744202004480001199BAA12813402248034223C26020121400208C8D854356C04B2B4270164A1C23C221008022480400C4D358940160224802C54984704024180041088A1A966D808';
wwv_flow_imp.g_varchar2_table(5) := '2CA53D09602964984F04024080049061E4ED8FBC7C05C2AEAF4F6D54E1A35F7B6594C11F0C94DD540C7B66983AF8AC6009606CFCF8C8D8F8C47D63E393FBC6C627C6C7C6279F1A1B9F3839363ED95835B4ECA708F37397CEA8505B5838C1E00F06CA6E2A';
wwv_flow_imp.g_varchar2_table(6) := '863D61DBB1D8C6B0B5B4F90402AE818F87CA04411040FB60C7409F6C08513F29446D5C08B15788DA7D42087911D44604FF2A8E406463D85ADABC86806B008420C97F022122852A81D04997A14E277D3E170F7ACCEE934F89B6C12EA4F105FF88400A819A';
wwv_flow_imp.g_varchar2_table(7) := '24FF2844A430263DC1B1D85B901EE26465AF99A1140A5E1FB606FD849CDD31C363761795359EE05FC9088010A26BA8E9214CEE2BB943E3CD578200E2813F215D3935E823C31907931D561981E89ADA1B7B0513729930598989C56B0288077EE2E24BD7AD';
wwv_flow_imp.g_varchar2_table(8) := 'CA17207573030110410DD79AF40AA2FD24A789A01B665E12403CF09319DF6B03743310CF3B8D00AE3D4904F0088ECB3D04A765CD14CE3B021893B7ED44BCA90716CE548A9944C02C02F00896492298F46E8F60C82C50FDF716CFFA70F7A34D99FE1B624D';
wwv_flow_imp.g_varchar2_table(9) := '22500A02357800CD3D027FBC012F0840CEFAD2D58A36F8645C8AF5D8281128080110811BDE401E859C2780B1F109B8FAF25E7E1E75588608B880004840486FC0FD2581D3042007BFBCB5173DADE78255290311E81501E749C05902181BC77ABF86D9BF57';
wwv_flow_imp.g_varchar2_table(10) := 'D0599E08B884802401DCB17249A4962C4E12C0D8780418D7FB2D3B31E53502357CE1C8E81D82BC7039470063D16D3ECEFC790DC872DE20203D01F7F6049C220039F831EBEFF5C6A4149408F486807324E00C01E03EBFC492BBFD1204FE571981C6BDCD6B';
wwv_flow_imp.g_varchar2_table(11) := 'DD09259D210021EA72C7DF094C280411281181DA48D9D77A2FC20FF552B8ACB2D2F5C70609DCFFB2BA60BB44C025043EDEBCE6ADCB649D009AEE10D7FDD62F050A6016012C0526AD4F7AD60940D0F5377BDDB1374710C052C0FEF75A866CA221DD203020';
wwv_flow_imp.g_varchar2_table(12) := '824D31D83711B085009602855EFFBD2A629500A4B074FD2508FC0F1A01AB63C01A0170F60FFAA2A7F22D04AC7A01D6084088C6BD2D0C9822024123B0D796F61609A0C62FFAD8B23AFB750C81C6481102F5D3861502188BBFE3DF8FBCAC43042A88406D64';
wwv_flow_imp.g_varchar2_table(13) := '2CFA0E8C79D5AC108054D39ACB23FBE63F117010013B4B62E3043016CDFE356B2E8F8396A748444022107901C66F091A27002138F805FF884036027D13407673DD732D10801D57A73B142C4104AC23709B69092C10003D00D346667FDE20506D0F205EFF';
wwv_flow_imp.g_varchar2_table(14) := '7B630C0A4A048C2330366EF60B42A63D00E32E8E710BB243223018023DDF211BA43BD30460DCC519041CD62502E61130FB50906102E0FADFFC05C51E89C0D208182380E68B3F969684678800119008987D1EC0180108B18CEEBF342FFF894091080CDA96';
wwv_flow_imp.g_varchar2_table(15) := '410210DC001CD45AAC1F0A02C6264B9304108AF1A827111814016393A54102A8F1F9FF412F0BD627020523609000CCDEDE2818273647040C22906FAC1421904102A0075084C1D8460808981B2B06092004C3514722500C02DB1F79F98A625AEADC8A1102';
wwv_flow_imp.g_varchar2_table(16) := 'D8F5F5A98D9DC5E059224004740456AF58B95A3F2E2B6D8400CA129EED12815011284A6F12405148B21D22E0210224000F8D469189405108182180B98579231B1A4581C27688806D044C8D192304601B4CF64F04AA844091BA90008A44D3A3B61A739784';
wwv_flow_imp.g_varchar2_table(17) := '1E3C129DA216880009A040305D6C0A837C6EE69CB874EE0DF1FEEB27C585A9635178EFD409A107E45F3C351195993D7B5AA08E8BFA50A662112001148BA713AD61D063C063406390CF9E3D1511C0FCC5773BCAB730372B50666EE66D813A8A14D0D64297';
wwv_flow_imp.g_varchar2_table(18) := 'BA1D1BE64967112001386B9ADE05C340C52C8F418F340674EFADB4D7401B68EBA2F41E4028F40CDAF1317D54747F2480A2116DB687197356BAD2889B59A545D10095EE3B62CCE0591DDDBDEB7AF19BB77E447CE9B76E157FF3D98F89C7FFE40EF1F89F7D';
wwv_flow_imp.g_varchar2_table(19) := '5A3CFF17BF211EB9FF93E291DFFB65F1479FBA453CF0898F8A9FDF3122365D759948FF810C66A5370122405FE9F3451F2B4FC6048645CBEE4B7B2480922C85193376A54F47EE7719DD608060C6C760C4E0D4FB18AAAF8807FC677E311AE4FBEEF8B0F8AB';
wwv_flow_imp.g_varchar2_table(20) := '4F6C1577DDB05EDCB96DADD878C50AB1F1F27A5465E786CBC4CE8DABC5EFDFBC517CFED6EBC4C3BF7D9338F8C79F145FDD737B2619A02FF40922286B70A27DE5C900CB48507E148E0009A0704845B4BBAE9AD5070B06ACCA1F345603243DE3DFF2331BA2';
wwv_flow_imp.g_varchar2_table(21) := '817BF8CFEF8807FCF6ABFBEE6AD7A62B12328087B07BDBE6B6B6A0DBACF472204BDB89010E80912235BD19E4EBC74C17830009A0181CDB5AA9D5978B951BB608CCC2EA04064BD685ADCEE78D3110B2DA19BEFAAA68E07FF973BB05066EDEF6F296DB293D';
wwv_flow_imp.g_varchar2_table(22) := '84FD9FDD15F581BE543DE80502803700D9547E3F31DAC1ACAF931A300496C0B49F36AB54A70C5D480065A02ADB1C5A79B9F8802481E56BD6CBA3F85F0D160CE07E060BDCEDAC018275FDB7FFF0B652067E2C79EB13E482BED0679A08A0170671AB74BE14';
wwv_flow_imp.g_varchar2_table(23) := 'B0C8AABB4C62B872785400CB7C2DB154AF0890007A45AC87F298B54000087A35CC705917BC5E269DC6EE7B7A2D0C971CAE3ED6F5E9F2651FA34F10013616555F20B8F9E633072AAF5B9C456AA803CC40A0483394870009A03C6C93967131AF1ADE2E30A3';
wwv_flow_imp.g_varchar2_table(24) := 'A94C0C16CC9618D82A6FA9186566E5EEBB7EFE815FD929E092EB7936D2D858842CAA6FA5177453794BC518FC695283CB0FAC80D952F5985F1C022480E2B0ECD812BC8115EB8645FAC2C620E85411E7D3831FBBF39FDF3DDCA99AD173900524A0DF3A0401';
wwv_flow_imp.g_varchar2_table(25) := '207412247D1ED8C0E507569DEA8578AE2C9D490065219BD12E2E6C5CE498E1E00D60B6ABAF5E935132CEC2E0D7674894C76E3CD6E17109773E41025FFACC2FB43D3F80E50074584ACA65ABD746A7A01736FA804D94C10F630890008C41DDEA084480F52D';
wwv_flow_imp.g_varchar2_table(26) := '66BBA536B8B031A60F7ED4FECAEFFE5274BF1E6917039E27F8EA7DB7252480E5C0ACBC4D085DB2E405F95D3672A3E88443563DE615870009A0382C0B6D6936B5E6C7CC8F5B7185765242631B572F8F1E40524D8304B0E1A98E19BB850009C02D7B44D260';
wwv_flow_imp.g_varchar2_table(27) := '6D8C3B05D181FCB8E7961D4ECFFC52C4B67F3C51883D01950912804EEA98716F0894599A045026BA7DB48D35B33E58AE5D7FB5D8FBABA37DB4D4BDCAF4CC2531FDEE5CF7827D94C09E00645755BBED07A8728CCD224002308B77D7DEF4C18F5DF5FD9FDB';
wwv_flow_imp.g_varchar2_table(28) := 'DDB54EDE020727DF167FFDBD57C4AF3FFC8CF8B9BFFD96F8F4DF7D47DCF5F7FF21A6CFCFE66DA2A772901D3AA012BD00A0E05E2001386413CCFEBAEB8F876CB0A61E54440C7A0CF8BF7CECFBE25F9F7D519C7AF39DA4490CCC032F4E27C74526203B7450';
wwv_flow_imp.g_varchar2_table(29) := '6D4237E8A88E19DB47800460DF068904E9D91F6BE9E4641F8903C7DF88667A0CFAA5AAE3CB4377DDB869A9D303E74307FD91E159795760E046036AA06C55490065239CB37DCC8C982155717DE65479BDC45F78ECB0F8E2BF3CBBA8CADD6323D13B01D4FB';
wwv_flow_imp.g_varchar2_table(30) := '00F0E521CCD48B0A169871F7CDAD3D0C781CD0B5C0E6D9D4000890000600AFC8AA78DC57B5877533664E75DC4B8C8D3D0CFEE7264FB755C3AE3C5E00B2EFCE9B049EE3DFA8BD0FA0AD600907D045F702744FA784EED8640F0890007A00ABCCA27879886A';
wwv_flow_imp.g_varchar2_table(31) := 'BFDFD91F3BFA7FF08D1F087DF0E30B438FFFE9AF09ECCAAB1780A87E4CC6BA17B0D4834126E5615F310224801807AB9FFAEC0F41306322EE35EC3B78B46D830FAFF6C21786CA76F1F3C8099DE0D9A02C970140A17B305182046002E52E7DE86B620CDA2E';
wwv_flow_imp.g_varchar2_table(32) := 'C5334F7FE5B9536D333F1E1EC2ABBD320B5BCA1C5E1F3FFB8FEEB90C000AF60309C0BE0D84EEFEDF7CDD353D4B04D7FFA1278E24F5E0F697F5F050D2491F899B473E94D4E2322081C26A820460157E21F4D91FA2EC1CBE0A514FE1C08F5A1B7E70B3E1F6';
wwv_flow_imp.g_varchar2_table(33) := 'F7D480A1C2BBAE6D7DF391CB0043A077E98604D005A0B24F2FCC5D4ABAC0E0C537EA928C1C8968F6FFDED1A4E43DBB772469D712F83213745472E9BAAB3CC63102A63E4900A6905EA21FDD03B87663EBFD814B145F947DF0F84FDAF2B0DBDF96E1D8C12D';
wwv_flow_imp.g_varchar2_table(34) := 'D7B71E3AD275774CCC60C421013864EA5DD77EB067691A73ADE7F8F1A31E3D3760B8C2E60F5E99F4A8CB9E6432611401128051B8177736E82CF8F033C793466BF51549DA8744435BFEF8206F156524013864D58D57ADEA491AACFF17340FE0CE1DEB7AAA';
wwv_flow_imp.g_varchar2_table(35) := '6FA370AF3ADA90D1769F26FB2701F48936662FCCDEDD42B7E6F501DCADECA2F38D465B960B0FFCB4099471501B6A5D72DD74CF8B316C90D115B37220D0B2468EC22C122380575CE1073AF0CEBEAEE1D4C4A25B7D712B8B3F375DF981C5991D72A6CFBFDF';
wwv_flow_imp.g_varchar2_table(36) := 'E1AC9BA7F2921406756E8C5F3F29F0CB446E6AECB65424803EECA37F6BAF5B75CC72E9477DBBD5E9E7BC7E7BAD9FFAAED5E90563C80E9CE13120CD901F0112407EAC9292CBB59FFB4A329748E095D79DCAE3BCAA8A6FF2A9749E18F7D56FFDC8F502DFB4';
wwv_flow_imp.g_varchar2_table(37) := '7BE053BBF254B15EA6A12D5B74DDD382D557AF6DFB2195F4F9F4317E73016F5B4EE7FB766C5A5E12401F886340E375D679C2CAE151D1E9C2D4CF3516167A96E61FEEF9B0C04F74DDB9ADF59C7DCF8D18ACF0FC9999A4375DF724B399C039BC3A3D0FC628';
wwv_flow_imp.g_varchar2_table(38) := '53EFF0FB0ACD261965204002C800C556D6F43BEFD9EADA58BF8D85F9A42FDF6E5B268257284102B06C4C7D109C3977C1B23406BAD708C0406FECA20B0224802E00957D1AAEAEEAE3CCB9F32A59D9F8F0E9D60B4975DD2BAB700F8AD9284A02B081BAD6A7';
wwv_flow_imp.g_varchar2_table(39) := 'EE0168D9954D2ECC5E4C740B4DF7447187122400CBC618AA2F4F24F8EF933F29ED873A924E2C26F0E4E2A1575FB72801BB4E234002482362F8589F05712FFBC899EA2E03D2DF5CE4CEBDE18B2DA33B1240062826B3B00EC64F85AB3E0FBD52CE8F74A8F6';
wwv_flow_imp.g_varchar2_table(40) := '6DC6A7DF6A915B5DDEE7B7298B6B7DDB928704600B79AD5F3C57A00EBF7DF4C7955C06C0FDFFE6A197959A6268E5E5499A097B089000EC619FF41CC232E04CEA19873A1FDC49EC6F334102B0897EB3EF109601477EFC56535B21EA74FF132C6C27866C0B';
wwv_flow_imp.g_varchar2_table(41) := 'C0FE6304162D03665AEF0A8C4BF8FB09F7FF21EDBD8574FFDB6D69F3880460137DADEFF432E0C0B133DA59BF93FA5B8BA189BEE98963067B089000EC61DFD6339601F8469BCAC48C397DBEF5BE3F95EF5B0C1DA08B921B9E0E7455C78CED224002B08B7F';
wwv_flow_imp.g_varchar2_table(42) := '5BEF98191154E6DE032FA8A4B7F1BEEFFC28911D5FFF050124194C5847800460DD042D01306878FCD800000C284944415433EA03044FCD1D38F166AB806729C8AEFF50E98A759B3DD3A07C716DF74002B06D8154FFD820D3BD80FD4F1DF3F6B980BDDF3C';
wwv_flow_imp.g_varchar2_table(43) := '9468079DA05B92C184130890009C3043BB10FA5EC0A937DF11D844C34E7A7B29B78FBEF0D86181479B9594BA67A3F218DB47800460DF068B24482F05B08906125854D0D18C7DDF7DA9ED978A71DF9FB3BF9BC6220158B44BA7975862D0C06D56E28104F0';
wwv_flow_imp.g_varchar2_table(44) := '13E0EAD8D51832FEDBE1FF49C4830E9DD6FE9D30481AA968C205B5480016AC80B7045F983A26F0DA6BA4B344801780A50006903AFFD013470406983A762DC6A61F64547261D71FEFF553C7E918BA0303BCD2FBD2B937D2A7796C000112800190551798ED';
wwv_flow_imp.g_varchar2_table(45) := 'F09B02B3674FA9AC8EBF19A04800034955C0003B70DCBDC172647A467CF19FFF4B892920335E889A646424E667DE8E72B15700020036C028CAE48711044800466016D140C76C977EDF7DBDCB97624002984531A094A87BBF754460B655C7B6630CFEFBFF';
wwv_flow_imp.g_varchar2_table(46) := 'F1C9440CC8DAC9ED5705D31B83C006240032506518978B0009A05C7CA3D67141E31784A283E60706C9AAE1EDB9BE16AB48A05935DA5DC72D363C65A7F26CC5E9C10F3930F8F36CFAA14C8481F6A3A6CA1B006668ABAAC115BD4800255A02EE6CD6FA1633';
wwv_flow_imp.g_varchar2_table(47) := '1FDC630CECBCDDA32C068B2A8F8172D7434F8A5E7F4C44D52F2246DFFACC8F36576ED8928BD45016017AC1C301263856010400ECF013612A8F71F10890008AC7346A516D7061A04619F203B33E0648FA6297A772FD63B06063501546DB36BF34B4FF3F27';
wwv_flow_imp.g_varchar2_table(48) := '9528510CDD30AB47073D7C402F6002820346AA2AF49B3D7B5A800C541EE362112001148B67D41A66FE596DA30F99F5D56B0566FD7E0608EAAB50977B063A09E0F6A08DA5005C7FFD761F641A54371041DA1B0009CCCF9C13C05461C0B838044800C56199';
wwv_flow_imp.g_varchar2_table(49) := 'D9126634CC8C58176716E82313B7061154551B5F1ADA77E0A8EA3EFA0D3F10539231400224006F0098013BD514F255DAF7D825F94900255803172BDC59CC8A45CCFA6911D13E0689CAC797864C7A01782CF9B5375A5F52D26551320D1AC39B8037A0301C';
wwv_flow_imp.g_varchar2_table(50) := 'B43DD6CF468004908DCBC0B918A445CD8A59C26080E85E80C96703D2AFF7862C59320E9A57368683CA5785FA24008FADA80FBC43AF987B83D07393AF25A8D5E5DE4672C08477089000BC33594B60DD0338ACBD74B355A29C94DE974E42E5F456AD565DD3';
wwv_flow_imp.g_varchar2_table(51) := '8604E09A457A9027FD1E41ACCD7BA8DE5751F4819D795559272195C7D81F044800FED8AABBA40B0BDDCB0C5AA2D1686B01EBF4B60C1E78850009C02B73B50B9B1E7CD333E5BF4474FAFCFBED42F0C86B0448005E9B8FC2FB84808BB292005CB40A652202';
wwv_flow_imp.g_varchar2_table(52) := '8610200118029ADD100117112001B868953E65FAF20F5E150FFEFB44A961FFF74FF4291DABB9880009C045ABF429D30F5F9E12F809EE3283FE9EFF3EC50CB29AAB4A93005CB50CE52202061020011800D95417EBD65C29AEDB704DA961FDBAAB4DA9C37E';
wwv_flow_imp.g_varchar2_table(53) := '0C2040023000B2A92E6EDA3A2C3EF6B35B4B0D375EF72153EAB01F03080C19E8835D1081A0117059791280CBD6A16C44A0640448002503CCE68980CB0890005CB60E65230225234002281960361F3602AE6B4F0270DD42948F0894880009A04470D93411';
wwv_flow_imp.g_varchar2_table(54) := '701D011280EB16EA229FFEEAEC0B97DA5FD6D1A56A5FA7672EB4DE07A0F7DD5763AC641D01128075130C2680FE529089574F8AEF1E7AA9D470EC64EB978DF5BE07D3A29AB57DD08A04E083953AC8A8BF17F0AD998BE2ECB99F961A2E5C6C79007ADF1D44';
wwv_flow_imp.g_varchar2_table(55) := 'E42987112001386C9C3CA2D97C2BAFCDBEF360C332DD11200174C7C8E912E9B7F2E2CB40BB6FD82ACA08685B0723DDB77E8E693F102001F861A725A5C43A5C1F88EF4A177D74F81A514640DB4A10FC2008FA56C78CDB11F0E58804E08BA53AC8A9FF361F';
wwv_flow_imp.g_varchar2_table(56) := 'F600DE7EE77C87D2FD9D429B685BD5A6FBAF90F03B2601F86DBF487A0C46DD0BF8E144EBA7BBA202057CE86DE2F65F7DF59A025A6513B6112001D8B64041FD97E905A467FFFA9AF50549CD666C234002B06D8182FA2FD30BE0ECDF9B917C2A4D02F0C95A';
wwv_flow_imp.g_varchar2_table(57) := '5D642DC30BE0ECDF0574CF4F93003C37A02E7E195E00677F1DE1EAA5490015B369DA0B383E75BA6F0DCFBC153F55A81AE0DA5F21519D9804501D5B469AA4BD80E74FFE9F0009C0958F0AE4F898BF341BD579F2F04B4969EEFC2750744CF8769204E09BC5';
wwv_flow_imp.g_varchar2_table(58) := '72C8BB62DD70526A616E561C9E7C4D1C7CEE45F18D279ECD15FEE9E923519DA4119958B16EB3FCE47FD510200154CDA2521F3CA1A79380CC1AE87FE5862D029EC5408DB0B2930890009C34CBE042E1419D55C3DB457DF5DABE1BC37E02DAE0E0EF1B42E7';
wwv_flow_imp.g_varchar2_table(59) := '2B92009C3751FF02C69EC06681418C80993C4F40D9CB466E142000B4D1BF0461D5F4515B12808F56EB51660C6204CCE47902CAF6D8058B7B8A801102A80F2D2BFEDB299E024EB189804B081821009714A62C44C007044C4D9A24001FAE06CAE83C02BE0A';
wwv_flow_imp.g_varchar2_table(60) := '4802F0D572949B0814808011029899BD385380AC6C8208048380A93163840082B11A1525029E216084004EDCBF8377013CBB30286E7E04CA28696ACC18218018A0C6541CF393081081CE08981B2B0609A04602E86C759E25024D04CC8D158304D0D48D11';
wwv_flow_imp.g_varchar2_table(61) := '1120025D10A8A407209EE9A2354F1301EF10F05D60931EC0D3BE8345F9898021048C4D960609608E7B0086AE1E76E33B02F3C6264B8304E0BB51283F113083C00B7B6E3036591A2380A652C698CD8CA9D84BC80894A4BBD131628C0062B0CCED6EC6FDF1';
wwv_flow_imp.g_varchar2_table(62) := '9308F88680D9316298006A5FF3CD1C9497081846C0D80620F4324C00DC0804E80C44606904CC6D004206A304C07D0040CE500504CAD1A1F168738C94D37C46AB4609A0D9BF5117A7D9272322E00102B5FF352DA40D0230BACB691A50F647040640C0F8D8';
wwv_flow_imp.g_varchar2_table(63) := '304E002FECD906251106C089558940D510684C35C78651C58C1340AC5D8377036220F8E921022589FC6049ED766CD6120198DDE9EC88004F12012710B03326AC104073A793CB00272E3C0A611F8186F1DD7FA5B3150268766EC5E569F6CD8808388440CD';
wwv_flow_imp.g_varchar2_table(64) := 'DA92D81A0134373CE8053874195294EE089450E2E9E65828A1E9EE4D5A238058B4B93D71CC4F22102C02563D61AB04C0BD80602F7A2A1E2180B57F745B3C3AB2F16195006285E905C438F0333C04E6ADCEFEC0DB3A01C45E40834B015883C169040A16EE';
wwv_flow_imp.g_varchar2_table(65) := 'C1F8DA2FB8D51E9BB34E0090F7853DA38FCA981B821204FE07810036FEF6B9A0A913041003C1A5408C033FAB8F803BD7BA330410BB435C0A54FFE20F5EC3DBE36BDD0D1C9C2100C0D15C0A58DF18812C0C444047A09874638FCD7BFE593A384500105002';
wwv_flow_imp.g_varchar2_table(66) := '84B51149006030540801DCF28BF6BA9CD2C9390288D199C3A620492006839FFE232037FD469DBCD3E52401C46B249280FFD73D35100233FFB6DB5D45C24902005820012E078004836D0406E85FDEEB7773E6573A394B004AC09804787740E1C1D81B04E4';
wwv_flow_imp.g_varchar2_table(67) := '6EFF36EC67392DB0F30400F4E2BB03735B649A0F0B4910F8EF3402F21A9DDB22272E193B2D67249C170400499B4B02ACA5B8390840185C4440BAFCDBE4CC6FEEB7FD0605C11B02508A4A66956E15BC8106EE14A86CC644A0140472362A67FB68D697D766';
wwv_flow_imp.g_varchar2_table(68) := 'CE1A8E14F38E00805BEC0D60738544003C18AC21A006BE57B3BE8E969704A01420112824189B4520F23EE5A0F7CBDDCFC2C86B02500AB51381C01E81646675963111280281C6946C056BFC9ADC9476EE915E295B5FFF952000A5794C04DBF6C97D02B959';
wwv_flow_imp.g_varchar2_table(69) := '88E501C94061C3B87704848807BDAC2967FB51ECEC7BB7C697B277FCAF1401E89A2E26033C4BD0C0C621BD031D28A635041AD12C2F33D44C1F0D7A39A154F69AA92C01482326FF31198C3EDA74DD9ADE013C04450A8D263134700124F598A82202918DE5';
wwv_flow_imp.g_varchar2_table(70) := '806EC0E6582E22C8197E1B5C7B35E02B37D32F65C9200820AD7C4C08374C49426892C228D674F22218C505507B6F61FE4A8465F5E59B54680C0D6D67F00703653715CB595C0EF06490C3D6B039968B089210D2574918C741124037D39EB87FC77984C3BF';
wwv_flow_imp.g_varchar2_table(71) := '3332ADC2D17BB74E30F88381B29B8ABBD93C7D3E946312402896A69E4420030112400628CC2202A120400208C5D2D4930864204002C800855961231092F6248090AC4D5D89400A0112400A101E12819010200184646DEA4A04520890005280F0306C0442';
wwv_flow_imp.g_varchar2_table(72) := 'D39E04109AC5A92F11D0102001686030490442438004109AC5A92F11D0102001686030193602216A4F0208D1EAD499083411200134816044044244800410A2D5A93311682240026802C1286C0442D59E0410AAE5A93711900890002408FC2702A1224002';
wwv_flow_imp.g_varchar2_table(73) := '08D5F2D49B08480448001204FE878D40C8DA930042B63E750F1E011240F09700010819011240C8D6A7EEC123400208FE12081B80D0B5FF7F000000FFFF4220BB9E000000064944415403008183DDB58F69E3B80000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16591147872711747861)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF40000021E494441547801EC554B4B1B5114FE924C46DB0C3169B56D52DB9D050B4A4969175D74E9CA5DFF402D94FE882282BF4270E1D2BDB874E14E1015DC29117C62C4';
wwv_flow_imp.g_varchar2_table(2) := 'B7711435D138DF89233346333717449019F8EE79CC3DE77C73EE63A25F46F295A744144FFC8404C20E841D50EA40A55C02E19ED8ABB313BCBED8C3EF0E133D6D657435DBBEF79CE79D4FFB2128116070E9709B0265FB107FBAD218EBFB86BFDFDB31D0F3';
wwv_flow_imp.g_varchar2_table(3) := '0943BFBAD1D7990089B130E7468CB8CC0F1A94083099D9FA5EBEB2FF67BB1466E2E1E90D0A01C9FCFFF156F478EA8D48954189809BA82D728ADECE6A72166751F71DE5D78FAFD06D9D535546430472EF1292787C710FBD9FAB5F2B8E9B219330904D55E7';
wwv_flow_imp.g_varchar2_table(4) := 'DCB802452001AE27C14CD9D44B0A64934DC85871D16B8698212EC61062D4190209703D09E698DB2C522097B144DE37CCAEED8B9B31841875864002DED8CDE2390A76C9EBF2E97C57387EA43DC023B61B6BC1BFD1695F51AF3138918761A5E5B478FDF574';
wwv_flow_imp.g_varchar2_table(5) := 'A50EF0EC5F39971113ED9AAD189C5CA5EA034FC5FC510C11E7FC97ED03B9137C131E30940818560A0473B0C0CC72F552A2ED627C61478AD3E6DA479B135403A144E06E96ADD34BF08BBD6874EDDD9C5A04185C84092FE8D38116818861622EBFEE834E71';
wwv_flow_imp.g_varchar2_table(6) := 'C668118839EB9B4C2691EBF82078118F3A7B240D9D478B0037E2C28E8DA9A52DE9C27CC1BEDD808D92D022C022174D2D28542CAC200DD3F95342F3D126A059AF262C241076E0F977A066DBDF715C030000FFFF800BE928000000064944415403003CEDFD';
wwv_flow_imp.g_varchar2_table(7) := '613602A1BA0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16591146996880747860)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECDD79901CD77DE0F9DFABAB1B4037EEAB7151A244899A91290A204859B42CD9B2651DA444CBB676626362EDB144D1226776FFD8D8888DD8F0';
wwv_flow_imp.g_varchar2_table(2) := '4A14673762FFDC7F2CCA9476FFD8B1BD3331112351A467D6F6D8B225CBE205EAE60192008106BA7174A3816EA0BBAAEBD8F7CB461340A3F2655655565566BE2FA46277E77BF9F2FD3E2FABF2976715EEFCBF8FB67861C03AC03AC03AC03AC03AE0D73A50';
wwv_flow_imp.g_varchar2_table(3) := '10FE21800002082080806702222400DE0D39012380000208204002C03A8000020820808077021A3047005481170208208000029E0990007836E0848B00020820E0BBC04AFC24002B0EFC17010410400001AF044800BC1A6E824500010410F05D60357E12';
wwv_flow_imp.g_varchar2_table(4) := '8055097E228000020820E09100098047834DA80820800002BE0B5C8B9F04E09A05BF218000020820E08D00098037434DA00820800002BE0B5C1F3F09C0F51AFC8E000208208080270224009E0C34612280000208F82E7063FC2400377AF0170208208000';
wwv_flow_imp.g_varchar2_table(5) := '025E0890007831CC048900020820E0BBC0DAF84900D68AF0370208208000021E0890007830C8848800020820E0BBC0CDF19300DC6CC214041040000104722F400290FB2126400410400001DF05DAC54F02D04E8569082080000208E45C800420E7034C78';
wwv_flow_imp.g_varchar2_table(6) := '0820800002BE0BB48F9F04A0BD0B53114000010410C8B5000940AE8797E010400001047C17088B9F04204C86E9082080000208E458800420C7834B680820800002BE0B84C74F02106E4309020820800002B9152001C8EDD012180208208080EF02AEF849';
wwv_flow_imp.g_varchar2_table(7) := '005C3A9421800002082090530112809C0E2C612180000208F82EE08E9F04C0ED4329020820800002B9142001C8E5B012140208208080EF0251F193004409518E0002082080400E0548007238A8848400020820E0BB4074FC2400D146D440000104104020';
wwv_flow_imp.g_varchar2_table(8) := '77022400B91B52024200010410F05D204EFC24007194A883000208208040CE0448007236A0848300020820E0BB40BCF84900E239510B0104104000815C099000E46A38090601041040C07781B8F19300C495A21E02082080000239122001C8D160120A02';
wwv_flow_imp.g_varchar2_table(9) := '08208080EF02F1E32701886F454D04104000010472234002909BA124100410400001DF053A899F04A0132DEA22800002082090130112809C0C24612080000208F82ED059FC24009D79511B0104104000815C089000E46218090201041040C077814EE327';
wwv_flow_imp.g_varchar2_table(10) := '01E8548CFA082080000208E440800420078348080820800002BE0B741E3F0940E766CC81000208208040E6054800323F84048000020820E0BB4037F1930074A3C63C082080000208645C800420E30348F711400001047C17E82E7E1280EEDC980B010410';
wwv_flow_imp.g_varchar2_table(11) := '4000814C0B9000647AF8E83C0208208080EF02DDC64F02D0AD1CF321800002082090610112800C0F1E5D4700010410F05DA0FBF84900BAB7634E041040000104322B400290D9A1A3E30820800002BE0BF4123F09402F7ACC8B0002082080404605480032';
wwv_flow_imp.g_varchar2_table(12) := '3A70741B01041040C07781DEE22701E8CD8FB9114000010410C8A400094026878D4E2380000208F82ED06BFC2400BD0A323F02082080000219142001C8E0A0D1650410400001DF057A8F9F04A077435A4000010410402073022400991B323A8C00020820';
wwv_flow_imp.g_varchar2_table(13) := 'E0BB4012F1930024A1481B082080000208644C8004206303467711400001047C1748267E1280641C69050104104000814C099000646AB8E82C0208208080EF0249C54F02909424ED20800002082090210112800C0D165D4500010410F05D20B9F8490092';
wwv_flow_imp.g_varchar2_table(14) := 'B3A425041040000104322340029099A1A2A30820800002BE0B24193F0940929AB48500020820804046044800323250741301041040C0778164E3270148D693D6104000010410C8840009402686894E2280000208F82E9074FC2400498BD21E0208208000';
wwv_flow_imp.g_varchar2_table(15) := '0219102001C8C020D1450410400001DF05928F9F042079535A44000104104020F5022400A91F223A8800020820E0BB403FE22701E8872A6D2280000208209072011280940F10DD4300010410F05DA03FF19300F4C7955611400001041048B5000940AA87';
wwv_flow_imp.g_varchar2_table(16) := '87CE2180000208F82ED0AFF84900FA254BBB082080000208A458800420C58343D710400001047C17E85FFC2400FDB3A565041040000104522B400290DAA1A1630820800002BE0BF4337E12807EEAD2360208208000022915200148E9C0D02D0410400001';
wwv_flow_imp.g_varchar2_table(17) := 'DF05FA1B3F09407F7D691D010410400081540A9000A47258E8140208208080EF02FD8E9F04A0DFC2B48F0002082080400A054800523828740901041040C07781FEC74F02D07F639680000208208040EA044800523724740801041040C0778141C44F0230';
wwv_flow_imp.g_varchar2_table(18) := '08659681000208208040CA044800523620740701041040C07781C1C44F023018679682000208208040AA04480052351C740601041040C0778141C54F0230286996830002082080408A044800523418740501041040C07781C1C54F0230386B9684000208';
wwv_flow_imp.g_varchar2_table(19) := '2080406A044800523314740401041040C0778141C64F0230486D96850002082080404A044800523210740301041040C07781C1C64F0230586F96860002082080402A04480052310C740201041040C0778141C74F0230687196870002082080400A044800';
wwv_flow_imp.g_varchar2_table(20) := '523008740101041040C07781C1C74F0230787396880002082080C0D0054800863E04740001041040C0778161C44F02300C7596890002082080C090054800863C002C1E01041040C07781E1C44F02301C77968A0002082080C05005480086CACFC2114000';
wwv_flow_imp.g_varchar2_table(21) := '01047C171856FC2400C39267B90820800002080C5180046088F82C1A01041040C07781E1C54F02303C7B968C0002082080C0D00448008646CF8211400001047C171866FC2400C3D467D90820800002080C4980046048F02C1601041040C07781E1C64F02';
wwv_flow_imp.g_varchar2_table(22) := '305C7F968E0002082080C05004480086C2CE421118B6404BA4655FA2AF61F785E523E0A7C0B0A3260118F608B07C04FA20D06A36A459BD228DCB17A57E6946962F4C4BEDFC29A99E7953964EBF268B93AFDAD7CBB278F215593AF5AA2C4DBD1E94D5CE4F';
wwv_flow_imp.g_varchar2_table(23) := '0675EB97CE07F33697AE88B6D5872ED22402080C59800460C803C0E211E84EA025AD465D9ACB55692E5DB61BEB39599E3B7B75237FDC6ECC8FDBDF27A5363B15BC962F9E97FAC205692CCE4BB3B624ADFAB2B41A0DFBD2366AD2AC2E0665F505DB8EAD5B';
wwv_flow_imp.g_varchar2_table(24) := '9BB50983CE3B3319B4553DFBA6D4664ECBF2C573B69D39692C2D4873D9B663FB600F257417027321E0B5C0F083270118FE18D00304620BB41ACBD2B872C96E8CA75636CC766F7E69FA9854CF4DCAB24D005636F276E36C37E8CDE55AB0818FDDF89A8A2D';
wwv_flow_imp.g_varchar2_table(25) := 'BB71D73682E4E0CABCD4E767EDD18133A24709AAD3C7A57ADA1E35B0CBD66441130BADBFA609FE440081140B9000A47870E89AEF022DD1BD75DDF0D6ECE1FBA553476569F2A854CF9E0C36C65AD60ACEE30FC74997DDB44720EAF61443F5CC09DB377B2A';
wwv_flow_imp.g_varchar2_table(26) := 'C1F651FBAA8988967174603863C352D32F90861E9200A46114E803026B0474E3AE1BD2DAB913A287DE5737A8AD56D3D64CE3857B2DD1BEE9465FFB1AF4FDACEDFBF9D3368959B47DE6FF08209036011280B48D08FDF156402FB6AB5F3A2FC19EBE3DB4AF';
wwv_flow_imp.g_varchar2_table(27) := 'E7E3F5107C5641569381257BAA6049E3B1470A5A4D4D60B21A11FD4620298174B44302908E71A017BE0AD843F87A415D7075FEE4ABA2E7D375C399378EE088C6EC94546D22A04734F4EE027BC8206F61120F0299122001C8D470D1D93C09E8D5FBB59953';
wwv_flow_imp.g_varchar2_table(28) := '523BF3A60417D1351B7D09CF1823C6E8AB607F5E7D158A628AA59597FE6EAE4E375A6FE5D58FCE34EBB5E0FA85EA99E3C1A90D35E8C772681381340BA4A56F85B474847EE457400FFB7285F8B5F16D2C2E4875FA0DD1ABF7F5307FCB1E05B856DAFB6FBA';
wwv_flow_imp.g_varchar2_table(29) := '61DFBF6BBB1CD8B74F3E7BEF9DF2C827EE91473EF90179EC731F926FFCE1AFCB373EFF5179FABFFF2D39F23F7F529EFE371F0B7ED7BFB5ECB1CFFD6A504FE7F9ECAFDC291FF867B74A717483189B24F4DEB36B2DB45A4DD16B05D4A03AF58690085C67D3';
wwv_flow_imp.g_varchar2_table(30) := 'A88B9E0EBA3685DF10E88F40A13FCDD22A0256C09EEFAD9D9BB41BBB63F665377853AF4B3D380FDC9F3D5DBBC4F4FEDF6EE4752F5F37FCB5B327A4B1742591BEEA8679DF8E2DF2C0E177C9C31F3B28BA117FC16ED89FFCC207E5DBBF7F50FEF82307E4F3';
wwv_flow_imp.g_varchar2_table(31) := 'EFDF299FBF73877CEA9D9BE4E0EEF57270D73A99D8500A96AF3F83D7583928D33A9F7AE766D179FEF8C307E46BBFFD5E79FE7FB409834D14BEF1AF7E5D1EFB9D5F96CFDCF52E295446134B0A1AD52B52B54741AAD3C7A471655EC45A059DF3E83FBAC1D7';
wwv_flow_imp.g_varchar2_table(32) := 'BB3D96EC7B441DAA7A84E4FC29D1E91E3178126A7AC2240148CF58E4AE27C17DE997E782ABC0F56236BD9F5C1F4C53B51F723EEDF105719FB78990DDC8E9865FF77E7B19ECBD9B37C8E1774CC8C3BF71A73CF5AF7F53BEF3C50FC9973F76BB3C78789F1C';
wwv_flow_imp.g_varchar2_table(33) := '9A1813D34BE321F34ED804E1D09E31B9EFF61DF295DFBA5D5EF89F3E162CFBB1CFDE239F3978AB18D3DB52D5A4B1745982070E592B350BE94AEE26EB7B4137FAC1B511C1F31BAAA2F1EB11127D0F89870951EE0639A5011552DA2FBA957101DD93D30FB0';
wwv_flow_imp.g_varchar2_table(34) := '7661683210ECE1CC9C963CEFE1E8437B344EDDABAB5FBED88E22D634638CE85EBE6EF0752FFCA9473E2A7FFA2F0ECB83F71C903DE395586DF4A3922EFBBEF7EC92AF7CE2BDF634C227ECEBE34152A27DED65796AA566BA51CCF5A9233D4266DF03BA8EE8';
wwv_flow_imp.g_varchar2_table(35) := '4592EDCC1A0B73A2A78CDA95312D9B0269EA3509409A4623477DD1C3DDAE8D7BCBEED5E821CFAADD2B0EFBF0CB3287EEC1696CDD7E781B6344CFE53FFCD1F7C9137FF06BC15EBE6EF0752F3C8D2E1363A52019D13EEA11094D541E387C7B108331A6AB2E';
wwv_flow_imp.g_varchar2_table(36) := '074704ECA1F0A63D45D05503299EA9B9BC644F7B1C177D0FE87B21ACABFA1E6A2C2D8415331D819E0448007AE263E63081D6722DACE886E9FAE15E9D7A23F820BCA120A37FE85E7FEDDCC9E0CB75BA496C8C29C8FEDD3BE5E18F1F0E2ED27BF003B7485A';
wwv_flow_imp.g_varchar2_table(37) := '37FAAE21D23E7FF963EF92A7FFF5C7E4ABBFF341B9FBB6FD620A9D7FDCA8E1925D3FD4342F4703EA97CE4BF5F4EBA2D73EB80C57CB5ACBD5D55FF99979817405D0F93B325DFDA7372915288D6D1663E2EDF9B55A4DA9CD4CD9F3BF27443FF0531A92BB5B';
wwv_flow_imp.g_varchar2_table(38) := '3606FDA29CA5C957450F61BB2BDF5C5AA8AC930FDC717B7018FDC9CF7F40BE7070F7CD953238458F0CDCF7EE6DF2F5CFBD5F9EFE371F97DFBEF77DC105849D86A2A64B93AF04DF7720F6E851A7F3A7A1BEAEDB7A54A8367BC68610EF698EC62684A5B12D';
wwv_flow_imp.g_varchar2_table(39) := '69E83E7DC8A10009400E07350D21156D02501ADFDA41575AD2D02FB9397B42C2AE1DE8A0B181566DD56BA28FBE5DBE10FF837DB5838572451EF9D82179EA4B1F91AFDDFF2ED10DE66A59DE7E6A6CFFEB476EB1B1FE5A1073A13CD251882DBBE15F9E3B2B';
wwv_flow_imp.g_varchar2_table(40) := 'B5D9D399BB53406FF70CEEFE589CB731C7DBF8DB8A521CDF22C50D9BF4575E3910485B082400691B911CF5A7BC7542CA5B767514913E284637A6B5F39399F8906F5C9E93E031B71D5EE457D00DFF6FDD254F3DF21BF285C37BED86BFDC9153962B4F8C95';
wwv_flow_imp.g_varchar2_table(41) := '8398F562C647AC41A154E9289CFAFC0559B447031A7ACB6047730EBEB29EC3AF9D3F6513C449D1753B6E0F8C31C17BA762DF4371E7A11E029D0A9000742A46FD8E04CA9B76C8C8F67D52E8706F4FF798F470A91E36ED688183AAAC7BA317A6ED07BBDEC9';
wwv_flow_imp.g_varchar2_table(42) := '10FFF9F67A61DF07DE7B9B3CF5F047E50B77ED79EB7EFC41753B4DCBD1E70FA8812602FA0CDFEE0421000010004944415403B589DB3FBD1EA06693443D22608FA7C79D6DA0F5F402507DCA63A747B48AA3EBA5B2F380E87B67A01D66617D16485FF32400';
wwv_flow_imp.g_varchar2_table(43) := 'E91B93DCF5484F078CEC7EBB94ECE14C63E25D17A0087AF57375FA0DD18BA6C49E63D7696978E9930D6BB353B27CF1BCB43AE8D7FE5D3BE41B7FF061F9DA67DEE3D51E7FD498E911017D86C163BFF341D9BF735B54F5B7CA75EF5A13001D0BFDFDAD8261';
wwv_flow_imp.g_varchar2_table(44) := 'FF62D709BD1EA476EE44EC0BFDB4CBC618FB1ED92A951D07A4B86E5C27F142A0AF0224007DE5A5F15501DDBBAB6CDB6BF76C6E11538A7FB87B65633B2DD5E9E3A9B84050CFF757A78F497D7E7635B4C89F053DDCFF89BBE5C92FFCB21CDCBD21B2BEAF15';
wwv_flow_imp.g_varchar2_table(45) := '3E75DB66F9FA7F7B8F3CF2F1C3F68851FCD3023A163A263A36C3B66BD69682473C07D78334E31F19D275A4B2F316A96CDB23FA5E19761C2C3F798134B6584863A7E8537E058AEBC664D41E0D28AEB77B38A683A301557D5CEC31D107A388C4BF882A49C9';
wwv_flow_imp.g_varchar2_table(46) := '666D31F870D79F71DA35C6C8FEBD13F2C47FF7ABB9B9AA3F4EDCBDD4094E0B1C9A084E91DCF39EF84F180C36BC536F88DE56DACBF2BB9ED79E12D243FDD5E0B9058BB19B31C64871FD4619D9F936BBD73F26FC43609002240083D4665981802955EC079E';
wwv_flow_imp.g_varchar2_table(47) := 'DDDBD93A21C6C45F055B8D8654ED795FFD7E81411FF2D5071B55A78E49ABBE1CC410F59F4279441EFEB8DDEBFF83C376AF7F7D5475CAD708E869812FFFD6ED8161C11E415953DCF6CF56A31E1C29D273EF6D2BF46962B0DC7327A576FE94E8EF7117A3CF';
wwv_flow_imp.g_varchar2_table(48) := '45D08B6447ECF97E1333C6B86D532F6D02E9EC4FFC4FDF74F69F5E6558A034BE5546F7BCC3EEF98C771485DE135E3DFD9A343ABCF2BEA3855C57599753B31FF071CFF71FD8B7579EF8FD5FB57BFDBBAE6B855F3B15088E061CDC151C0D38B06F4FACD975';
wwv_flow_imp.g_varchar2_table(49) := '8C82DBEDAE5C8A55BFD74A7AB1AADE05D2E87079457B8E7F74E29D52DAB8BDD72E303F025D0B9000744DC78C490818BBA75CD9B1EFEA15CFF14F0934ED9EB8EE712D5F984EA21BA16DE88588357BD441AF4508AD74B540F7E87EF98EF7C8B77FFF50F08D';
wwv_flow_imp.g_varchar2_table(50) := '7B5727F3A347013D1AF0F8EFDE29070E1C1013E388519004D884ADD1E7DB04F502C4E599D31DEDF52B4579D376D175DEB0D7AF1C5EBCD21A2409405A47C6A37E994251F450E8E8EEB74927F784EB07BD5E89BF3CDB9F2440AFE4AE4EBF292D7B7E376A38';
wwv_flow_imp.g_varchar2_table(51) := '348647EC21FF3FB9FFB6A8AA947721A047031EFFEC7BED2981BB44ADA39AD031D36F16D40B04A3EA7653AEE7FB350168B53AB8D0CF9EFA1ADDFD76BBAEEF8E154337FD621E043A112001E8448BBA7D15288C6E90E076C18DDBC4C4D8D35BED8C9E9F4FFA';
wwv_flow_imp.g_varchar2_table(52) := '79E9F58BE7A53E77D62E22FA8243BD6AFB1BFFEA23F2F9F7EFB4F5F97FBF043409D047243FF2897B6CA2588EB598E5D9297BAA682E56DDB895F4FA934E8E2E1863A46CD7695DB7751D8FBB1CEAE54520BD719000A4776CBCEC99DE22A84F3FAB6CDF13FB';
wwv_flow_imp.g_varchar2_table(53) := '435E2FBCD25752607A1159CD9E5A68C5D9F32F96837BFBB9BD2F29FDE8763E7FE776D12728C6395AA463583D37193C663ABAE598359A0D69D5E37DD995B1EB4765FB5ED1A762EABA1D730954436020022400036166219D0A14376C96913DEF8C7581A07E';
wwv_flow_imp.g_varchar2_table(54) := 'B0EA9D059D2EA35DFD60E37FEE44BBA29BA6EDDD3ACEC6FF2695C14CD0EB02F409827BB76D8CB540BD8E43AFE7885539AA52A124A6588AAA65D7DDB1958B5CEDBA1C59990AB9154873602400691E1DCFFBA6E77A4776EE97923D7C6A0AE1ABAADE4D603A';
wwv_flow_imp.g_varchar2_table(55) := '78B850186B73B92AB5732725CE057FFBEC86E7ABBF7D0FB7F885610E60BA26014FFCCB7B65DFB64D914BD331AD9D3D99C8C3A4745D2C6FDA21A6506CBB5C63D7555D272B3B0E489C44A16D234C44600002E19FAA0358388B402052C014444F098CEC7A9B';
wwv_flow_imp.g_varchar2_table(56) := '1446D6DE4F6FA4383A26A5B1CDD2EBBFD6724DF4B9ED7A7E37AA2DDDE03CFAC0DD6CFCA3A00650AE49C09FFECB0FC64C021A36C13B21495C2FA2E7F2CB9B77DEF0544B638C5D1F3788AEABC113FD6C2220FCF35C20DDE19300A47B7CE8DD5501DDF88F4E';
wwv_flow_imp.g_varchar2_table(57) := 'DC2A233B6F91923DA4AA1BFD911D7BA5628F10884D12AE56EBEA87EE1DEA15E3CD18E77575E3FF9D3FFA301BFFAEA4FB33D36A1210E77440D3267AD5336FDAA33C8D9E3BA347A6D6ED7D57F064CB915DB7D8C3FDB70517B1EABADA73E33480C000044800';
wwv_flow_imp.g_varchar2_table(58) := '0680CC229213D047085776EC93CAF67DA2D7099890C3B0B197D86A49EDBC3D346C0FFF47CDA3E7FC75E31F558FF2C10B6812A0A703F66EDD18B9704DF46AE74F89D8B18FAC1C55C118D1A301FA601FEEEB17FEAD1148FB9F2400691F21FAD75781FAFC8C';
wwv_flow_imp.g_varchar2_table(59) := 'C4B9A54B138DAF3E70B8AF7DA1F1DE045692800F8A8E55544B8D2B9744EFE58FAA47390279162001C8F3E8129B53A0B97439F84A5F67A5AB85FA68DF83136357FFE2475A0526C62BC16398458C44FD5B9E3B27CDA52B51D52847A04B81F4CF460290FE31';
wwv_flow_imp.g_varchar2_table(60) := 'A2877D1168C9F2DC5989F3FC80C73EFB0139B4A7B3EF2BE84B97693496808ED5639FBDC7D6752701ADC6B25D07FAF31449BB70FE8F40EA054800523F4474B01F02CB17CE48C31E01886AFB81BB6F97FBDEB333AA1AE52913D0317BF837DE17D9AB863D02';
wwv_flow_imp.g_varchar2_table(61) := 'A0896064452A20D0A14016AA9300646194E863A2027AFE57BF4320AAD1BBDFB55FBEFC9BEF8AAA46794A05EEFBE713F299BBDE19D9BBFAC573A2EB4464452A2090330112809C0D28E1B805F411AEBAF7EFAE25B277CB0679FCF7DE1F558DF2140BE84581';
wwv_flow_imp.g_varchar2_table(62) := '0FDD7B9BECDDBCC1D94B7D5CB07EF1539CD341CE862844E02D816CFC4202908D71A29709092C5F382BCDC85BFE8CE8837EDC679013EA10CDF4554093804783BB37DCA3D9AC2E8A1E09E86B67681C8194099000A46C40E84EFF045A76C31FE750EF0387DF';
wwv_flow_imp.g_varchar2_table(63) := 'CD457FFD1B8681B77C68EF4679F8A377442EB73E7F21D645A1910D51C17B81AC0090006465A4E8676F02ADAB57FDB79ACE76F66DDF2C5FFE58BECEFB4F2D2CCB53AFCCC813CF4ECA43FFE185E075FFE37F2FEFFFDF9E14FDF9E85FBD2A5AC70993F1C2FB';
wwv_flow_imp.g_varchar2_table(64) := 'DEBB470EDFBA5B5CFF5A76DD58BE309DCC03825C0BA20C8194089000A46420E8467F0574CFBF7EF9A27321C6D843FF9F3EE8AC938542DD98AF6EEC7523FFC9FFF33FCB1FFFC77F943FF9EB23F2ECD153C16B7266C5427F7EEBB997E58BFFEE07B94E0282';
wwv_flow_imp.g_varchar2_table(65) := '5301F7DF2926E2B1D10DBB8E3416E7B330CCF431B502D9E918094076C68A9E762B60F7ECEAF3B391737FE9A3EF93AC3EEC6775A3BFBAC15FDDD847067DB58226025FF9CB9F5CFD2B9F3F26C62AF2A58853012D7BA4A87E6986A300F95C05886A8D0009C0';
wwv_flow_imp.g_varchar2_table(66) := '1A10FECC9F40DD9EDB8DBAE75F0FFD3F78CF81CC05BFBAA7AF7BF9BAD1EF2580D3B30BBDCC9E8979F5D6C0A85301BAAEF098E04C0C672A3B99A54E91006469B4E86BE702CDA6C4B9E7FF2BF71FECBCED21CEA11B7E3D7FAF1B7D3DAC9F4457F4284012ED';
wwv_flow_imp.g_varchar2_table(67) := 'A4B90D3D15F0D087FF59641797E7CE89D87527B2221510C8B000094086078FAE470BE8F95C7DE4ABABE6DDB7ED95437BB2F19CFF23530BC1857BBAE14F7A83FDC0E1DB5D4CB929D3B13EFCCE3DCE78749DD175C7598942046E12C8D68442B6BA4B6F1188';
wwv_flow_imp.g_varchar2_table(68) := '2FA00F76A9C738F7FFD087D2BFE1D373FC7A05FFE7FFAFBF95A437FC2ABA6FDB26F9E207DFAEBF7AF17AF453316E0B5CB820D26A7AE141907E0A9000F839EE5E44DD5C5C887CDEFF67EEBA4D0E4EB89F14376C2CBD854FCFF12775A8FFFA7874C3AF7BFE';
wwv_flow_imp.g_varchar2_table(69) := 'DFF9A30F8B1E1EBFBE2CCFBF4F8C55E43377B96FF7D46F0A6C5CE18E803CAF0749C796B5F64800B23662F437B640FDCACAAD6E61339862491EBAF71D61C5A998AE7BFD7A0B5F2F9DD18DBCBE1EFECD83A2AF6FFEE1AFCB5FFE0F9F9017FF974F8B6EF8F3';
wwv_flow_imp.g_varchar2_table(70) := 'F6DC83B8560FDD7BABE83A1056BF65F7FEA36E1D0D9B97E90864418004200BA3441F3B16682E2F4933E2DBFE1EB07BFFBA27D871E3039861F5907FB77BFDAB1B7CDDD8EB465E5F0FDEBD4FF4A5B73AFAB4B71F365C3AF69F39E4FEB2A0E6D282E8F74784';
wwv_flow_imp.g_varchar2_table(71) := 'B5C17404AE0964EF371280EC8D193D8E21A0F772B722AEE27EF0036F8BD1D2E0ABE8857EDD1EF25FDDC35FDDE0EBC67EF0116467895FFCE5B73B3BABEB90AE4BCE4A142290510112808C0E1CDD0E1768351BA24F740BAF21F6FCEF3B5379CE5B37FE7AA1';
wwv_flow_imp.g_varchar2_table(72) := '9FABEFEDCA74C3AF87F457F7F0DBD561DACD027A2444EF02B9B9E4DA94FAC29CE83A756D0ABF2170B34016A790006471D4E8B353A071E592FDC00EBF7ADB1823F7DF91BE87FE74B3F1BF7EC3EF44A13054E08BBFF22E3126FCDB0275E3DFB87C29747E0A';
wwv_flow_imp.g_varchar2_table(73) := '10C8AA00094056478E7EB717B087FD3501685FB832F5AE5B77CBA18974DDF7DFE9C65FCFF1EBF97DDDE35F898AFF762B7068CFB8E83AE19ABFA11794B6C2934AD7BC94F92090CD184900B2396EF43A44A0595B92667531A47465F2A7DFEF3EEFBB526B70';
wwv_flow_imp.g_varchar2_table(74) := 'FFED74E3AF7BFD7A8E9FF3FBC98DD1A7EF745F0F1267BD4AAE37B484C06004480006E3CC520624D0D0ABB61BF5D0A5154A15F9D4BBB787960FBA40AFF6FFF2B75F88BDD8C77EF7DEE04AFED833503196C0A17D9BC5794BA05DA774DD8AD51895BC13C86A';
wwv_flow_imp.g_varchar2_table(75) := 'C02400591D39FADD56401FFED3B6E0EAC44F1F7A8798ABBFA7E1877E035F9C27FBAD1EF2BFEFDDDBD2D0EDDCF5412F06FCD2AFBDD719576371C1594E210259132001C8DA88D1DF5081567D599A35F7E17FFD36B8D006065CF0E85FBD2A71EEF3D78DFFA3';
wwv_flow_imp.g_varchar2_table(76) := '9F39241CF2EFEF001D3CB0D5B980963DBDA4EB98B312851E0A6437641280EC8E1D3D5F23A0176AB55AAD3553AFFD690A85D45CFCA7E7FDBFF5DCCBD73A17F21B1BFF10983E4CD60B43F76E09BF3854D72D4E03F4019E268726400230347A169CA440F0C0';
wwv_flow_imp.g_varchar2_table(77) := '96CBEE47FF463DF52DC9FE44B515F7BC3F7BFE5192C996DFF50EF7B70406B70336B91B2059F56CB796E5DE93006479F4E8FB3581465DF410EDB50937FE668CDDFBBF65C78D1387F4971EFA8F73DE5F6FF3E3B0FF6007E9FE5FDAEB5C6073E9B2341BCBCE';
wwv_flow_imp.g_varchar2_table(78) := '3A14229015011280AC8C14FD740AE8B3FFF5106D5825532A4B1A2EA0D3ABFEE31CFAD7ABFDD9F8878D66FFA6EFD9382A85F248E8025AADA6B496ABA1E514F82690ED784900B23D7EF4FEAA40B37AE5EA6FED7F7CFACE5BDA170C78AA5EF51FB5487D346D';
wwv_flow_imp.g_varchar2_table(79) := '1A9295A87EE6B15CEF06387CEB2E676851179A3A67A6108114099000A46830E84AF702CDE59A73E643B70CFFDE7FBDF02FCE55FF5FF9E41DCE5828ECAFC0831F7C877301CD1A47009C401E15663D541280AC8F20FD9756BD16BC5C1487F66E74150FA4EC';
wwv_flow_imp.g_varchar2_table(80) := 'EBDF7B2572397ADE5FF742232B52A16F027B36869F02D085EAFA26F65480FECE0B812C0B90006479F4E87B20D08CB83F5BCFE94E8C5582BAC3FC4FD4DEBF1EFAE7BCFF30476865D9BAAEE835232B7FDDFCDF56A31EF9B8E99BE7624AFE04B21F110940F6';
wwv_flow_imp.g_varchar2_table(81) := 'C7D0FB089AD545BB43D60875887ACE7BE88C0916E895FF51CD3DF4A1774755A17C4002876F9D085F52B3218D25F73527E1335382407A044800D23316F4A44B81A88BB25C0F77E972911DCFF6FC1B53CE79D8FB77F20CBCF0AEB7855F33D26AB5229F3839';
wwv_flow_imp.g_varchar2_table(82) := 'F00EB3C0810BE461812400791845CF6368396FCB3232B179FD50859E7A6546A2EEFB67EF7FA84374D3C20FEEDB2CC6847F6BC4CA3A17FED4C99B1A6402022914200148E1A0D0A50E04ECDE58CB1E920D9BC31833F467E8BFF0E64C58F7DE9ACEB9FFB728';
wwv_flow_imp.g_varchar2_table(83) := '52F1CB9EF111B1198084FDD3EB00C4AE7B61E54CCFBB403EE22301C8C7387A1B45B0F1777D10DB0460D857D54710C981AF00001000494441541DFED787FE783B80290D5CD7993D9B3784F7AED5147DFC7478054A1048BF000940FAC7881E3A048204C051';
wwv_flow_imp.g_varchar2_table(84) := '7ED7DB86FBF8DF3887FFD3708BA283D0DB225702A0D70144AD7BDEC27910785E422401C8CB487A1A47ABBE2CFA611C16FE1EC7B7BB85CD93E4F4A98B8BCEE61E387CBBE8DEA6B31285C31128149DCB6DF19D004E1F0AD32F400290FE31A2870E81A80F61';
wwv_flow_imp.g_varchar2_table(85) := 'FD0A60C7EC7D2F3A3DC7ED627D47EED3020EDFB2CDD9B2269FCE0A14E654203F619100E4672CBD8C24EA43F8D0FEAD4375893AFF7FFF2FED196AFF58B843C0B83F1E830B011DB3538440DA05DC6B78DA7B4FFFBC16D073B0510980447C88F71B30EAF63F';
wwv_flow_imp.g_varchar2_table(86) := 'AEFEEFF70874DFBEDE0AE89A9B04C0A593DFB23C45460290A7D1F42D96A65E891DFE044063CFE14E6C1C1D9A8A7EF98F6BE1FBB66D721553366C0113FE1C80A06B8D7AF083FF209055011280AC8E1CFD16D15BB1EACBA112A6589489F1E17D07C0E94BEE';
wwv_flow_imp.g_varchar2_table(87) := '6F8DBBCBF5B8D9D0A8281894C0843E0B206A61AE5B50A3E6A53C8302F9EA320940BEC6D3AB6882E7B0351D7B61F6F07FD44E5C3FC1A2EE00E8E7B2697B30025117A10EA6172C0581EE044800BA73CBE55CFA61D658BA2C8D2B97FAF09A97C6E2BC0CF4BC';
wwv_flow_imp.g_varchar2_table(88) := '69B0F58F388CDBC7918CBA0360CF901F51DCC7D073D1B4AE39C6E87FDB8713DC7E9AE011007D6FE87BA471C5BE57FAF11E5C5A90C86B66DA87CAD4AB0279FB410290B711ED221EFD36BDEAF431A99E795396674EC9F28533523B7752AA674F24F2AA9DD7';
wwv_flow_imp.g_varchar2_table(89) := '36A76CDBA7ED328EDBB627ED0751AD8B9EAE99C57EF8DAFFAF9978ED4F23C6FEA12FFB2385FF9FD8B42E85BDA24B370814C23F2235610E8E42DD3043E77FB4966B523B3F19BC379667A6ECFB6FDAFE7D2A91F79EBE87F5BDACEFE9E599D3B6CD3745DFEB';
wwv_flow_imp.g_varchar2_table(90) := 'CD2AB7A7763E52F99B237CEDCE5FAC44D44640F738F40341F7FC9BB52569DA0FA3E6725582BD9B36F5BB99A457EB07EDDAF3F5BA8CFAE539593AFD9AF4FE21A41FBFFA0AEFD5C45829BC9012041C02BBC72B624A95D01A49EC4D37AB8BF6BD7054EA0B73';
wwv_flow_imp.g_varchar2_table(91) := 'A2EF8D66BD26C1FBCFF1FD16A11D0A29D0F7B2B619BC07ED7B5CDFEBD5E9E3D2B04704426661725B81FC4D2401C8DF987614517DFE82DDD8373B9A2789CAFA1CF5FAFC6C6F4DE9B6DF7508A0B7D6991B01B780AE7BADDEDE3BF5057DFFE98AEC5E54D2A5';
wwv_flow_imp.g_varchar2_table(92) := '2DDBEF867DEF27DD2EED654B8004205BE395786F750F24F1466336D8ACB9AF928F6E66F01F9CD17DA28657023DAE82CD9AFB51D1FDB41CE67BBF9F71F5ABED3CB64B0290C7518D1D93FDF44AF05063ECC5AE56745C60B55A25CB3FA32EF2E34B80B23CBA';
wwv_flow_imp.g_varchar2_table(93) := '49F4DDBEFF82EB549268ABF336F428803DFCD7F98CCC911B011280DC0C65378118298C0CEF42B442A5C787F418F7EADBB28768A716C29F13207DFE7768FF66E71226C6CACE720A532060D7A1B05E986249A4A724D648A134BC75A050B1EFFD9EFA2F1EFD';
wwv_flow_imp.g_varchar2_table(94) := 'CB67A8EE4FD07CC64C54D70914C7B6883E30E7BA4903F9D5D88D7771FDC6DE96658C886D4742FFD93D2CC70778E86C0915E8637EEFBE6D6FDBD6BEF987BFDE763A13D32330355F9356C3F1A4C99E130091C2BA7131C60C3C684D5E4A63EE0475E09D6281';
wwv_flow_imp.g_varchar2_table(95) := '03172001183879BA1658DAB0492ADBF64A513F880AEEAF3F4DA2E7FAC1A31BFECA765DE6584F4D1A63C4141CABB0DDF8DB14A0A765F43AF3573E79873CFC9B074513017DF4AFBE74E3AFC941AF6D337FFF05F456BFD0A5D8E4D3AE81A1C5710A74235CB6';
wwv_flow_imp.g_varchar2_table(96) := 'EF3F7D1FEA7B23CE3CDDD631B6BF85522578AF57B6ED91A27DEF77DB966FF3E5355EC7A7675E4326AE1B048C11DD208FECDC2F2313B7CAE8EEB7CBC8CE5B927FEDB26DEE7A9B8CD8F62BDBF749321F3EF6E357F7C2A4FDBF56BD26BA17D7BE743053F530';
wwv_flow_imp.g_varchar2_table(97) := 'FF8377EF93AF7FEE907CE78F3E1CBCD8F80FC6BED7A54CCDBB2F52D5E4D32470085F93004D8883F79EBE47F4BDD2A7F760C5B65DD9B15FF43DDFAB0FF3675F800420FB63984C04BA77501E91C2E806FBE1309EFCCB1E6128AE1B93825D867E7026D26923';
wwv_flow_imp.g_varchar2_table(98) := 'E2DA6BD26B0044867D0C40F8975701FB9E116357C224E2B36D19FBDED0F74851DF2BEB937F0FEA7B3BD1F75F127167A28DFC76920420BF63EB4164F6C337A90F600FB408B13381A82300896DFC3BEB16B511484C800420314A1A1AB44070F1A2DD73722D';
wwv_flow_imp.g_varchar2_table(99) := '37F243DC3533657E0B441C3C3211EB9EDF78F9893ECF919000E47974731F9B11638C33CAE94BEEF3B8CE9929F45C20220328F0F1E9F90A92F9F05983333F849E07502C39015AADDE1ED5EA6C9CC25C0B1C999C73C6670670D78CB303140E4020DF8B2001';
wwv_flow_imp.g_varchar2_table(100) := 'C8F7F8E63E3A53743F48E585933D7EDF40EE0509304CE0F445F737E69988E433AC5DA6239016011280B48C04FDE84A40EF6B76CD787A76C1554C1902A10251EB8E49E016C0D08553900A81BC77820420EF239CF3F8F443D898F0EB0026672FE55C80F0FA';
wwv_flow_imp.g_varchar2_table(101) := '25706A76DED1B41153AA38CA294220FD022400E91F237AE81008EE0410135EA3D190236786F78D6BE11DA324CD02BACEB41C5F94658C11AE0148F30826D1B7FCB7410290FF31CE7784C688145D8F306E09DF7896EF55A01FD105B78FB6ECBA13D6B8739D';
wwv_flow_imp.g_varchar2_table(102) := '0B9B89E908A44B8004205DE3416F3A1630628AE17702E867F88B53AE43B91D2F90193C1098BAB464A30C4F008275CED82AFC3FB7023E044602E0C328E73C46E3BC13A025CF4F5ECCB900E1252D707AEE8A3D70149E00AC5C7C4A0690B43BED0D56800460';
wwv_flow_imp.g_varchar2_table(103) := 'B0DE2CAD0F0285B2FB62AC533324007D60CF7593CF1F3FE78CCF44AC73CE9929CC80801F5D2401F0639C731DA5298F88713C95EDD4D9593932EDBEA73BD74004D791C0D3AF5F9453E7C29F1F610A452994473B6A93CA08A451A090C64ED127043A11D00F';
wwv_flow_imp.g_varchar2_table(104) := '635308BF0EA0B95C9517A7781E4027A65ED76DB6A4595F0E25D004C054480042817250E04B082400BE8C748EE32C8CAC1313F15096E74F5EC8B100A12529F0D44BD3CEE6745D2BD8A34ECE4A142290010112800C0C125D8C162854D6392B711D809387C2';
wwv_flow_imp.g_varchar2_table(105) := 'EB049E3F76F6BABF6EFE356A5DBB790EA6644BC09FDE9200F833D6B98EB4B06E8333BE53E72F8A3EDCC5598942EF059E7EFD92346BEE6F902C8CBAD735EF1101C88C00094066868A8EBA044CA922C684DF96D5AAD7E4C5D33C16D8654899C891531745D7';
wwv_flow_imp.g_varchar2_table(106) := '95300B630A62CA95B062A6E740C0A7100A3E054BACF91530C592B80ECDEA635D9FFCE9A9FC02105922027AF85FD795B0C60AA3EB45D7B5B072A62390250112802C8D167D0D15D02BB30B11876627CF9CB7A701F4096FA1CD50E0B1C091334B327976C629';
wwv_flow_imp.g_varchar2_table(107) := 'A0EB98AE6BCE4A146658C0AFAE9300F835DEB98EB6B87E5C8C719C0658AECA5F1EE56E805CAF043D04A7EB46CBAE23A14DD875ABB86E2CB4980204B226400290B511A3BFA102C1298042F81703B55A2D79EED899D0F929F05BE0C91FBFE97CFCAF29E869';
wwv_flow_imp.g_varchar2_table(108) := '26EEFFCFF35AE25B6C2400BE8D789EE30DF6D0C69D114E4E9F139E0AE824F2B2F0E9D72E4AE3B2FB91D12B7BFFE14798BC8423E84C0B9000647AF8E8FC5A81E2FA8D620AE1AB75B3B6284F3C37B97636FEF65CE0A997CE883E31328CC1D8234BC50D9BC2';
wwv_flow_imp.g_varchar2_table(109) := '8A999E0B01FF8208FFA4F4CF8288732050185D2FC1A900472CCF1D9D14BDE0CB518522CF049E3BEABE43449F3659B4EB96672C849B730112809C0FB06FE1C5D9536BD696E4C5E9CBBED1106F88C0377F3C237A6428A438981CECFD1B3E2E038C9CFEC7C7';
wwv_flow_imp.g_varchar2_table(110) := 'B058A37D1CF59CC75C1CD52BB5C3CFD5B61A7579F2C72772AE40787105745DD07522ACBE31468A11B7980AFF10C8A000094006078D2EBB054CA92CC511F777039C3C3D2D4FBF3EEF6E88D2DC0B3CFDFA2539797ACA1967C16EFC4DB1ECAC4361D605FCEC';
wwv_flow_imp.g_varchar2_table(111) := '3F09809FE39EEFA8758F6D7CAB33C65663599E78E6B8B30E85F91778E287C7C5B5F7AF02255D97EC3AA5BFF342204F022400791A4D62794BA0B461A3E89180B726B4F9E5E4E469D1F3BF6D8A98E481C0377F7C5E4E9E72EFFD9B62498AEBDCB7967A4095';
wwv_flow_imp.g_varchar2_table(112) := 'FB107D0D9004C0D791CF7BDCA620A5B12DE2FAA7B77D3DF9238E02B88CF25CF6F5EFBD2ABA0EB8620CD621F6FE5D44946558800420C38347D7DD027AE5B629959D954E4E9D917FFB039E0EE844CA61E1377F3C23F505F7837F0AE58A4D2237E7307A42BA';
wwv_flow_imp.g_varchar2_table(113) := '51C0DFBF4800FC1DFBDC475E288F486983FB035CCFFF46DD039E7B280F037CFC1F5EB6E7FE979D9117ED112463D72167250A11C8B000094086078FAE470B94366D177D3680ABE6C953A7E5DF7E8FA703BA8CF254F6CD17CF4A637ED61992AE33C1C57FCE';
wwv_flow_imp.g_varchar2_table(114) := '5A14E641C0E71848007C1E7D0F628FF341DE6A35E5D95727E5C899450F44FC0E51C7F86BDFFD85F34B7F54A8B4715B64E2A8F5782190650112802C8F1E7D8F25A01FE68552C559F7E4F45979F4AF5E71D6A130FB024FFCD371695CB9E40CA4A0E7FE376E';
wwv_flow_imp.g_varchar2_table(115) := '77D6A1302F027EC74102E0F7F87B11BDDECAA5494054B0272727B92D300A29C3E57AE1DF332FBD111941695CF7FEF9688C84A242E60558CB333F84041047402FE88AFA92A056B329DF7EE1354E05C401CD589DA9CB75F9DADFFE545ACD86B3E7C5D1F552';
wwv_flow_imp.g_varchar2_table(116) := '1C735F38EA6C80C24C09F8DE591200DFD7004FE237858294B7EC92A87F7A5BE057FFFAD5A86A94674CE0AB7F7D34F2D0BF8891F2E65D9CFB17FEF9224002E0CB4813A714D78D4971FDC64809BD2BE09B3F3A17598F0AD910D0ABFE9F7939FA814FA50D9B';
wwv_flow_imp.g_varchar2_table(117) := '449FFB9F8DA8E865EF02B44002C03AE0954065DB841422EEED6ED697E55BCFBE2C7AD8D82B9C1C06AB63F8277FF3A3C87BFE759D286FDD9D43014242205C800420DC86921C0A986259E27CD04F9EBB200FFD87177328E057488FFE975F48B3B614197479';
wwv_flow_imp.g_varchar2_table(118) := 'EB84986229B21E15F2234024222400AC05DE0914D78DC77AC4EBC9D353F2A56FFDC23B9FBC04FCA56FBD24B10EFD8F6F0D4E0FE5256EE24020AE40216E45EA21902701DDE38B7A3680C6FBC39FBF268F7DF74DFD9557860474CC7EF8F3A3913DD643FF15';
wwv_flow_imp.g_varchar2_table(119) := '0EFD473AE5AF0211A90009802AF0F24EC0148AC1A900FD1915FC7FFAC14FE59B2FF28541514E69293F327559FED30F7E12D91D3DE4AF89A0183E0623B1A8904B01D6FC5C0E2B41C511D03B02CA9B774456D547057FEBB957E5C8F495C8BA5418AE808ED1';
wwv_flow_imp.g_varchar2_table(120) := '83FFEE1FA5D56A4576A4BC792787FE2395F25981A856044800561CF8AFA702A58DDBA564CF014785AF17057EF9C917646AC1FD0D7251ED50DE3F011D9B07FF9FEFC7BBE86F53BC71EF5F6F691981E10B90000C7F0CE8415C8156531A8BF3B27CE18C54CF';
wwv_flow_imp.g_varchar2_table(121) := '9E90C6E58B6277F5E2CE1D5AAFB26D8F94623C1F40938087FEE259928050C9E115E8C6FF2B4FFF24D6C63F38F2B36577EF9DD5F5F1CA25A99D3B29F58BE7A559B54788ECB4DE1BA685FE0AD0FAAA0009C0AA043F532DA0B7722D4D1F93EA993765F9E239';
wwv_flow_imp.g_varchar2_table(122) := 'D12F74A9DA0FDEEAB91389F4BBBC7DAF142AA3916D9D3C3B232401914C03ADA01B7F1D93675F3B15B9DCC2C83AD1842FB26254057B8A4193507DD56D225ABB302D4B536FC8D2F4F158494854F3942330080112804128B38CEE05EC1ED5F2DC19A9DA8D7F';
wwv_flow_imp.g_varchar2_table(123) := 'B37AF3D7F536AECC4B7D7EB6FBF6AFCEA917038EEC38207A61D8D549A13F3409F8E29FFF902301A142832BD08DFF7D5FFB3BD131895AAA29166564FBBE58632C11FF82247471E1A65A4D7B1440D7D5E5B9B3F6E854F3A672260C5F801E5C132001B866C1';
wwv_flow_imp.g_varchar2_table(124) := '6F2913D0BDFEEAD993B23C774E5C5FE2529FBF20AD7AADE7DE9B7245F4963053887E5B703AA067EE9E1BD08DFFFD5FFF87587BDC3A7E8B1EF00000100049444154A6952D1362229E0219A753BAAED51D49A7AEABCB3601A8DA2354BA0EC769933A080C43';
wwv_flow_imp.g_varchar2_table(125) := '20FA936E18BD6299DE0BD417E682BD7E3DE71F85A11FC8CD364707A2E66B575EDCB0594A9BA2EF0CD07975AF9323012A31F8976EFCEF7BFCEFA5B17439D6C2754C93FA963F5DD75A8D7AE472F5E8941E0D685C9E8BAC4B854109B09CEB054800AED7E0F7';
wwv_flow_imp.g_varchar2_table(126) := 'A10BE8C6BC76FE94E84BF7A4E274C894CAA2E776E3D48D53A7BC71BB94376DB7558D7DB9FFAF47024802DC464997061BFFAF7D77E5A2BBA8C6CDCA37FCE99846558D5BAEEB9A29966255D775B87A6E526A33A7EC512AEE20898546A5810990000C8C9A05';
wwv_flow_imp.g_varchar2_table(127) := '450934EC39553D6C5A5FB860AB46DFC76D2B05FF2F6DDC26A654097E4FE43F6F6D34B68A31F1928087FEFDF35C139008BEBB11DDF8DFFFA7DFB787FD6FBE1E64ED9CC6D88DBF5D3782673DD8DFD79677FBB7AE6BFAD5D2C644AF1BABCBA8DBD354D57327';
wwv_flow_imp.g_varchar2_table(128) := 'A419F388C5EA7CFC4C5680D66E142001B8D183BF8621D06AC9F2EC9454CF1C173DBCDA4917F483B834B6A59359E2D5B51FEEFA94B8D2A69DB1EA9F9C3E17DC1D70E44CF48629568354BA49406D83C3FE8BF33795B59BA0EB463989DBFDDA34AEEB5C79EB';
wwv_flow_imp.g_varchar2_table(129) := '9E3625E19374DDD63B59745D17BBCE87D7A40481C10890000CC699A58408E84552D5E963B27C6926A446FBC9FA1CFF919D07ECA1FA78E7EBDBB7123DB56C4F05E886C4C4785CAC5E13A0F7A2EB862ABA656A7422A0A65FFCB31FDA04F14AE46C3A56FAB5';
wwv_flow_imp.g_varchar2_table(130) := 'CFFA90A7C8CA3D54288D6F91915DB7D8A34FE58E5AD1757D69FA0D1B0BC96247703D57A681B50224006B45F87B4002ADE0F6BDAAFD206C54A33FD4AFEF943EC86564E256D19FD74FEFCBEF7A2460D30ED1C7C6EA86256A1927A7CEC857FEF3CF64EA72F4';
wwv_flow_imp.g_varchar2_table(131) := '4562516D51BE22A0967A8A25CE05A13A46E52D3BA534BE6D65E63EFF57BF59727477E7EBA21E0DA89E3916BC07FADC459A4720548004209486827E093497ABF670FF9B529B392DAD66FC7BA54DB12C233BF68BEEF99B981761251543498F046CDB23C644';
wwv_flow_imp.g_varchar2_table(132) := '9FF73D796A4A1EFAF72F24B568EFDB79D426547A0E3D0AC2D8A33495ED7BA5DF7BFE6BFB614A76BDB447A34676EC934ED64B5DF7F53D109CFAB2EF89B5EDF277B202B476B30009C0CD264CE9A3805EE057B587FCF582BF4E16535C3726A3136F97E2864D';
wwv_flow_imp.g_varchar2_table(133) := '9DCC9668DDD2D866D173CA7A4F7954C37A24E0ABFFF5F5A86A9447087CE95B2FC933AF443FEDD1E8B73BDA046D98EB87DE423ABADBAEA3EBC623A2BAB158DF0BB5336F8ADEFA7A63097F21D05F81427F9BA77504AE0AB49AC11E7F707B5F8C7BA8AFCE25';
wwv_flow_imp.g_varchar2_table(134) := 'C618D1C3EF23BBDE66CFB55656270FEDA7DE7150DEBC2BE8575427BEF5CC2FE4E9A37A4743544DCADB09A8DD33BF78AD5DD10DD38CB1EBC8965DA209DA0D0543F8C3944744AF0B286FDE196B1D59ED62B35E93DAF949D12302C20582AB2C09FEA4A97602';
wwv_flow_imp.g_varchar2_table(135) := '2400ED549896A8803E106569AAF3F39DC5D10D3262F7A8F4C334D10EF5D8589004D8BD4D63DCA7035AF683FCF1BFFB39D70374E1ADE7FDBFFCED17ECB6D07D3BA83176E36FC7A214E31B1DBBE846D7B3E83AAB49ABAEC39D34529F9F0DBE5320CEF50E9D';
wwv_flow_imp.g_varchar2_table(136) := 'B44B5D04DA099000B453615A32026FEDF59F8C75DFF6EA428DB11FEA760FAA62CFF71746D6AF4E4ED5CFD2D816296DDA11B99737796E56BEFA57AFA4AAEF59E8CC57FFBF9725EAE250634C30063A16698CA96013585D8735193026FE476DB3B628B57393';
wwv_flow_imp.g_varchar2_table(137) := 'A2DF376033A0348696B93ED1E1F602F1D7CAF6F3331581F60276E35F3D7322B8CA592F766A5FE9E6A97A2EB7B2F316093E348BA59B2BA4688AF6B1641395A82E3DF3D21BF2F46B3C0E36CA69B55CAD9E79F9D8EA9FA13FD55EC720B4420A0AF4A240EDA3';
wwv_flow_imp.g_varchar2_table(138) := '9E16D0753B6E97F40982CB17CE486DF6B49004C455A35EA70224009D8A513F96805ED0D4AC5E8E5577A59211BDD02FB8BD6FDD9864E59F3E6256EF0777F5574F057CFD1F380AE032BABEECEB7FFFB2DDE6B90FFDEB5E7F79E3B6EB674BF5EF7A3460546F';
wwv_flow_imp.g_varchar2_table(139) := '5D0DD66DF7A9A3EB03695CBE28F5CB248FD79B74FE3B738409900084C930BD27017DE4A96EF8E234A27B49952DBB64C4EEF917CA237166494F1D7B183AB833A05874F6E9E4D41979EA95F3CE3A144A607472FAAC93C2140A52B6EB8B7470585D52F02FB8';
wwv_flow_imp.g_varchar2_table(140) := '40D0AEE3E52D3BC5C43CBAA547CF9A8B0B29E83D5DC8A30009401E47350D31C5FC70D68BA474CFA8B469BB8889BF672429FA67F416B4188F9C7DFCBFFE2445BD4E67571EFFDB9F46764C1FD11C77031AD9D8A02BD875BCBC6987040F0F1ADD106FE931DF';
wwv_flow_imp.g_varchar2_table(141) := '4BF11AF3AF1611870B900084DB50D28380DE8F6DEC9E5A58135AA61F84C1B9D124BFC8276C817D9E5EDAB0494A1B363B9772EAC2823CF1ECA4B38ECF854FBD74564ECDBA9FF3AF87FEA39CB36068CA15D1755FDF03C6B1813736B92C8EB9D7AB2CC44B1F';
wwv_flow_imp.g_varchar2_table(142) := 'D329400290CE71C97CAFF47CBE2601ED02D1C3FC7AB8BF9CC1C3B8EDE209A6D90F713D8AE1FA30D77ADF7EE1A8FEE0D546E0F1EFFEBCCDD46B938C4D28D558EC5EF4B5A919FECDAE33FA1EA8ECDC2F059B10B48B441F77AD47C9DA95312D8E00755C0224';
wwv_flow_imp.g_varchar2_table(143) := '002E1DCA7A12A804F7676FB11F6E2362EC9E8C299625B8227AE256D18BA27A6A3C8533172AA352B6E7775D5DD33DDC17A638A7BBD6484DD466EDF4EBFF2E6FDE15AC4BD74FCBC3EFC575E332B2FB56296FDE29FA1ED1F78A2604FA6C037D0FE521466248';
wwv_flow_imp.g_varchar2_table(144) := 'A70009403AC72527BD3252D9B6572A3B0F4865C7FE95439EFA216793819C04785318A5F16D911BA9A77F3E7DD37CBE4F8832D16F7F2CA5EC613F498E992996441380915D2BEF95CA0EFBD326D0B939DA912456076D51D52D507017538A40EF0285F24870';
wwv_flow_imp.g_varchar2_table(145) := '8B9FEE21F7DE5ACA5B3046A2CED93E7FEC8CF0EF4681277F74FCC6096BFE0A4CADED9AC9B9FBB35059E7CF7B2577A397BD804800B23766F438E502C591F576C72DFC8E86C9F373A287BC531EC6C0BAF7D4ABB3D25C5E0A5D9E31468A71AF9817FE21B02A';
wwv_flow_imp.g_varchar2_table(146) := 'C0CF280112802821CA11E850C0D8231EAE4718EB53DE8E9C98EDB0D5FC567FE1CDF3A2F7BB8745A8D78B98CA685831D31140A04B0112802EE1980D8130013D9FAB17768595EBF4A843DE5AC797D7F3AF4F39432D8E8E895E18E7AC4421026B04F8335A80';
wwv_flow_imp.g_varchar2_table(147) := '0420DA881A08742C50583FEE9C47AF789F5A5876D6F1A5509F8FE08A35CAD2352F650820102E4002106E4309025D0BE855EB7A2420B4815653A6166AA1C5BE143C7DF482F3CB6E4CA92C6AE98B07712625403B71044800E2285107814E058C9142B922AE';
wwv_flow_imp.g_varchar2_table(148) := '7F474EBB9F7AE79A372F652BE7FEC3BFF8A750B6E7FEAD655EE2250E04D224400290A6D1A02FB91230C5F00420D8E4359BB98AB79B608E9CBAE89C4D8F00382B5088401B0126C513200188E7442D043A16706EBC5A2D796172AEE336F336C3D4DC1509FB';
wwv_flow_imp.g_varchar2_table(149) := 'D648630AE234CC1B06F120306081C28097C7E210F04660E51A80F0E701B41A0D6F2CC202755E0068E9560CC3E6663A02ED04981657800420AE14F510E85040F75E4DB1183AD7E90B5C03D06A38EE84B04700B8003074F5A100819E0548007A26A40104DA';
wwv_flow_imp.g_varchar2_table(150) := '0B9862495CF7AFB71AF5F6337A34D565A076FA50258F38083501019A882F400210DF8A9A087424604A1511638F634BFB7FA7EC1180E062C0F6C5B99FAAB19F9EBB121EA7DAD9A300E115284100815E0448007AD1635E041C02A660DF5EBA110BABD3D24D';
wwv_flow_imp.g_varchar2_table(151) := '6058A127D35D0676E3EFE2F34488303B12A0722702F613AA93EAD44500814E048C984EAA531701041018980009C0C0A8591002082080403F0568BB33011280CEBCA88D0002082080402E04480072318C0481000208F82E40FC9D0A9000742A467D041040';
wwv_flow_imp.g_varchar2_table(152) := '000104722040029083412404041040C07701E2EF5C8004A07333E640000104104020F3022400991F420240209B02DC2099CD714B67AFE95537022400DDA8310F020909B0114C0892661040A0630112808EC998018164045ACDE60D5F85ABCF05F4E1B5AA';
wwv_flow_imp.g_varchar2_table(153) := 'A75F03DC6A3557FFE427025D0B306377022400DDB931170289081CFCDF9F9243FFC77F095E77D99F3EBC56E3D5D81341A4110410E84A8004A02B3666422029819634EB352F5F227ABC232947DAF15780C8BB152001E8568EF9104000010410C8B0000940';
wwv_flow_imp.g_varchar2_table(154) := '86078FAE23800002BE0B107FF7022400DDDB312702082080000299152001C8ECD0D171041040C07701E2EF458004A0173DE645000104104020A3022400191D38BA9D1F01638C18E3DF2B3F234824C31260B9BD099000F4E6C7DC08F42470FFFB0EC8E73E';
wwv_flow_imp.g_varchar2_table(155) := 'F43EF9BD7BDF2BBFFBC17FEEC54B63FDDC87EE904FDF794B4F76CC8C0002BD099000F4E6C7DC08742D604C41C6B6EC90F2C8A854D66D9091F5635EBC34D6F2C8BA2076634CD77ECCE8BB00F1F72A4002D0AB20F323D0AD80DDF6F9FC28DC95D82D42B77E';
wwv_flow_imp.g_varchar2_table(156) := 'CC8700023D099000F4C4C7CC08F426D06A367A6B20C373373D8E3DC3C3969AAED391DE0548007A37A4050410400001043227400290B921A3C308208080EF02C49F84000940128AB481000208208040C60448003236607417010410F05D80F89311200148';
wwv_flow_imp.g_varchar2_table(157) := 'C69156104000010410C894000940A6868BCE22800002BE0B107F520224004949D20E02082080000219122001C8D060D155041040C07701E24F4E800420394B5A420001041040203302240099192A3A8A000208F82E40FC490A900024A9495B0820800002';
wwv_flow_imp.g_varchar2_table(158) := '0864448004202303453711400001DF05883F59011280643D690D0104104000814C089000646298E824020820E0BB00F1272D400290B428ED21709D404B5AD7FDC5AF1D09B4B0EBC88BCA0874284002D02118D511882F6044FF175ADFF70D5CB07D0FFED3';
wwv_flow_imp.g_varchar2_table(159) := '9EC8E8E4E03FFA0B2FCF05083F79011280E44D691181150163375E85F0B7986EFF2F2F3B36802BADE4F6BF1A7B4B11422234C6DAA9614839931140A03701FB0EEBAD01E6460081700153288617DAD30357EA4D4779BE8B161B11B13BEDF26D43746B05F8';
wwv_flow_imp.g_varchar2_table(160) := 'BB1F022400FD50A54D0456058AA5D5DFDAFE5C58ACB59DEEC3C4A8D8DDC9930F42C488407F054800FAEB4BEB9E0B98880460E9E28CB49A117BC239346C361A72E1FC3967645176CE9929CC9500C1F4478004A03FAEB48A402010B517FB93C959F98BEFFF';
wwv_flow_imp.g_varchar2_table(161) := 'D4BE7E2E7FF18FBFF0E3F5FD9FCBFF6B637E75FA426014F61F53749D3E099B8BE908201057800420AE14F510E842202A01D0269BD545692CCE4BE3CA253F5E36D6666D494377BF0AEED327EE9929CD8F0091F44B8004A05FB2B48B800A70219B2A74F58A';
wwv_flow_imp.g_varchar2_table(162) := '933C75D530332180402040021030F01F04FA23A01BB1E076B6FE349FDB56D58C5300B91DDE8E02A372FF044800FA674BCB08886EC44CA98C4487026AA6C95387B3511D01043A102001E8008BAA08742A608A252954463B9DCDFBFA85917562489CBC5F0F';
wwv_flow_imp.g_varchar2_table(163) := '4420E8A70009403F75691B015390C2BA711C3A1428AA99B5EB7036AA238040070224001D605115816E048AEB6D02604CAC598D31624C7E5F7110F4D07F6016A73275722D4070FD152001E8AF2FAD2320C106ADB2CE29315A2AC87D77EC937FF19183F2B9';
wwv_flow_imp.g_varchar2_table(164) := '0FBD4F7EEFDE5FB2AFF7E6E2F5B95FF925F96F6C4C1ADBFD77EC773A68217BFFAAC00B81FE0B9000F4DF98252020C5F12DC19E7D18C552BD290B85F552B4E7BDCB23A35259B7DEBE36E4E2551E5D2F251B93C6D6A88C851104D38364697C73F03BFFF15D';
wwv_flow_imp.g_varchar2_table(165) := '80F8FB2D4002D06F61DA47C00A1447C7C49447EC6FE1FF7FEDE4942DCCEFB703EA37FFFDF4D8691B63F8FFF582C9E2C886F00A942080406202240089513ED563E400000DBC49444154D21002E102C6EED9479DD73E35BB2033B317C31BC978C9CCEC0599';
wwv_flow_imp.g_varchar2_table(166) := '9CBDE48CA2B86193D84325C23F0410E8BF000940FF8D590202814071FDC6E067D87F56F6904F8515677EFACF8E9F168D312C90E0F07F8451D8BC4C470081CE0548003A37630E04BA12289447A530B2DE39EFE4ECBCCC5EC8DF5180D9B94B76EF7FC1197B';
wwv_flow_imp.g_varchar2_table(167) := '716CB3E873139C9528F4448030072140023008659681800A1823E5CD3BEC116EA37F85BE7EF6E6B4B49A8DD0F2AC15341B0D893AF76F0A05296FDC26FC430081C10990000CCE9A2521207A8B5B21E296C093E7E764766E3E375A172ECDCBC919F7510D3D';
wwv_flow_imp.g_varchar2_table(168) := '3D624A95DCC44C20BD0930F76004480006E3CC5210784BA038BEF5ADDFDBFDA2E7C97F7A2C3FD702FC4CAFFC6F85DFDDA087FD4B1126ED9C98860002BD099000F4E6C7DC08742CA07BBB7A24C03563702D803D6FEEAA9385B299D939BBF7EF3E9AA157FE';
wwv_flow_imp.g_varchar2_table(169) := '475D1B918558E9635202B433280112804149B31C04AE0AE8F9EE528CF3DD3F7D6352F468C0D5D932F8A325CFBE7AC2F6DBB1F7AFD745C4B0B08DF07F0410485880042061509A43208E40717443E41D0127672EC9850C1F05D0EB1866E6AF38398AEB3709';
wwv_flow_imp.g_varchar2_table(170) := 'E7FE9D44DE1512F0E00448000667CD9210B826A07BBE31EE0878F6B553D26A36AFCD9791DF9ACD863C7B74D2D95B3D1252B606CE4A14228040DF044800FA464BC308B805F43A80A8AF0A9EB9382F3317E6DC0DA5B0549F65A07D77754DCFFD473D1ED935';
wwv_flow_imp.g_varchar2_table(171) := '3F65791420A6410A90000C529B6521B046A014F125417A0DC073F628C09AD952FFE773AF473FF5AF34B625F571D04104F22C400290E7D125B6D40B1447C7A418F1F8DB994B97653643D702ACECFD473CF56FC3A6C86B20523F78743071011A1CAC0009C0';
wwv_flow_imp.g_varchar2_table(172) := '60BD591A02370A1823A58DDB239F0EA8E7D35B19B816A0D56ACA33474FDE18E39ABF8C3152DEB463CD54FE440081410B90000C5A9CE521B046A030B22E726FF8BC3D029085A30017E6E665E662C4DEBF3DE2A1DF8EB886813FBD170060D0022400831667';
wwv_flow_imp.g_varchar2_table(173) := '7908B41128D93D62BD2ABE4DD15B939ED53D6BC713F5DEAA38A45F62EDFD178AC1118F217591C52280C075022400D761F02B02C31228AE8B732DC015397BEEDCB0BA18B9DCB367CE46EFFD07E7FED745B64505FF048878F00224008337678908B41558B9';
wwv_flow_imp.g_varchar2_table(174) := '2ADEB42D5B99D892EFBD74422E5C721F625FA93BD8FFD6162FCBF75F89BEEF9F67FE0F765C581A022E011200970E65080C50A030BA5E4A639B9C4B5CACD5E5E5D78EC95CC413F69C8D245C585BBC227FF3E2ABA27D73355DDCB0590A95515715CABC1520';
wwv_flow_imp.g_varchar2_table(175) := 'F0610890000C439D6522D056C04879EB849862B16DE9EAC4D7672ECB0F7E76343812D06C3456270FFC67B35197A5854BF2373F3A2AB397ABCEE51B7BEEBFBC7997B30E8508203058011280C17AB334049C02BAA12C8D6F73D6D1C2D9854579FA999FC93F';
wwv_flow_imp.g_varchar2_table(176) := 'BCF80B79F3F4B45C5AACE9E4FEBF5A2DB97879495E3A7E4AFEFEC84BF21FFFE917A27D895A70697C6B646213D506E5F91520B2E10890000CC79DA522102AA01BCB4225DE857293172ECBF77E7E5CBEF38F2FCA9FFDEDF3F2E77F7744FEFCBBFA7AD1FE4C';
wwv_flow_imp.g_varchar2_table(177) := 'F265DBB46DFFD9DFBD204FFDD38FE585A327E5D4DCE5D018AE2FD0DB1CE37CFBE1F5F3F03B0208F45F8004A0FFC62C01818E044CB124E50EBF24A765F7CC5BF6907CB35E93E6B2BEAAF667922FDBA66D5B97A1CBEA24207DE88FC6D4C93CD4F549805887';
wwv_flow_imp.g_varchar2_table(178) := '254002302C79968B8043401F0FAC47021C55325154DEB83DF251C79908844E2290430112801C0E2A21E543A0B275424A639B331B4C696C8B94B7EECE6CFFE9F8600458CAF00448008667CF9211700B182395AD7BA4BC719BBB5E0A4B75CFBFB26D4F0A7B';
wwv_flow_imp.g_varchar2_table(179) := '469710406055A0B0FA0B3F11402085028582DD8B9E90911DFBA4501E91B4FFD33E56B6EF9360CFDF263069EF2FFD1BB600CB1FA60009C030F55936023105F4213A2313B7CAC8CE03F69CFAB8986239F21B046336DD633513F4A5B87E3CE89BF6B194E1D3';
wwv_flow_imp.g_varchar2_table(180) := '163D62303B0299122001C8D470D1599F05F419017A71E0C8CE5B6464D72D52DEB23BB846406F19D43263ECC6B88F2FB537C62EA358125D6669C326A96CD915F465C4F649FBA6FDD07ABC108823409DE10A90000CD79FA523D09540A1322A7A6FBD1E6E1F';
wwv_flow_imp.g_varchar2_table(181) := 'DDF30E59B7FF7619DDFF1EFBD29FFD79AD3BB0D2FEBA7DEF165D6665C77E296DDA6E93011EEFDBD5203213024316200118F200B078041211D03DF34241740FBCDF2F7BEE21912ED388EF02C43F6C81C2B03BC0F21140000104104060F002240083376789';
wwv_flow_imp.g_varchar2_table(182) := '08208080F702000C5F800460F863400F10400001041018B80009C0C0C95920020820E0BB00F1A7418004200DA3401F10400001041018B00009C080C1591C020820E0BB00F1A7438004201DE3402F10400001041018A80009C040B95918020820E0BB00F1';
wwv_flow_imp.g_varchar2_table(183) := 'A7458004202D23413F10400001041018A00009C000B15914020820E0BB00F1A7478004203D63414F10400001041018980009C0C0A85910020820E0BB00F1A7498004204DA3415F10400001041018900009C080A0590C020820E0BB00F1A74B8004205DE3';
wwv_flow_imp.g_varchar2_table(184) := '416F10400001041018880009C040985908020820E0BB00F1A74D8004206D23427F10400001041018800009C000905904020820E0BB00F1A74F8004207D63428F104000010410E8BB000940DF895900020820E0BB00F1A7518004208DA3429F1040000104';
wwv_flow_imp.g_varchar2_table(185) := '10E8B30009409F81691E010410F05D80F8D329400290CE71A157082080000208F4558004A0AFBC348E000208F82E40FC6915200148EBC8D02F041040000104FA284002D0475C9A460001047C1720FEF40A9000A4776CE8190208208000027D132001E81B';
wwv_flow_imp.g_varchar2_table(186) := '2D0D23800002BE0B107F9A054800D23C3AF40D0104104000813E099000F409966611400001DF05883FDD022400E91E1F7A870002082080405F044800FAC24AA308208080EF02C49F76011280B48F10FD430001041040A00F0224007D40A549041040C077';
wwv_flow_imp.g_varchar2_table(187) := '01E24FBF000940FAC7881E22800002082090B8000940E2A43488000208F82E40FC59102001C8C228D14704104000010412162001481894E610400001DF05883F1B022400D918277A89000208208040A20224008972D218020820E0BB00F167458004202B';
wwv_flow_imp.g_varchar2_table(188) := '23453F1140000104104850800420414C9A420001047C1720FEEC0890006467ACE829020820800002890990002446494308208080EF02C49F250112802C8D167D450001041040202101128084206906010410F05D80F8B325400290ADF1A2B70820800002';
wwv_flow_imp.g_varchar2_table(189) := '08242240029008238D20800002BE0B107FD6044800B23662F417010410400081040448001240A409041040C07701E2CF9E000940F6C68C1E238000020820D0B3000940CF843480000208F82E40FC59142001C8E2A8D1670410400001047A142001E81190';
wwv_flow_imp.g_varchar2_table(190) := 'D911400001DF05883F9B022400D91C377A8D0002082080404F0224003DF13133020820E0BB00F16755800420AB2347BF114000010410E8418004A0073C66450001047C1720FEEC0A90006477ECE8390208208000025D0B9000744DC78C08208080EF02C4';
wwv_flow_imp.g_varchar2_table(191) := '9F650112802C8F1E7D470001041040A04B0112802EE1980D010410F05D80F8B32D400290EDF1A3F708208000020874254002D0151B3321800002BE0B107FD6054800B23E82F41F0104104000812E044800BA406316041040C07701E2CFBE000940F6C790';
wwv_flow_imp.g_varchar2_table(192) := '08104000010410E8588004A0633266400001047C1720FE3C089000E4611489010104104000810E0548003A04A33A020820E0BB00F1E7438004201FE3481408208000020874244002D011179511400001DF05883F2F022400791949E2400001041040A003';
wwv_flow_imp.g_varchar2_table(193) := '0112800EB0A88A000208F82E40FCF9112001C8CF581209020820800002B105480062535111010410F05D80F8F324400290A7D12416041040000104620A9000C484A21A020820E0BB00F1E74B8004205FE34934082080000208C412200188C54425041040';
wwv_flow_imp.g_varchar2_table(194) := 'C07701E2CF9B000940DE469478104000010410882140021003892A08208080EF02C49F3F011280FC8D29112180000208201029400210494405041040C07701E2CFA30009401E479598104000010410881020018800A218010410F05D80F8F329400290CF';
wwv_flow_imp.g_varchar2_table(195) := '71252A0410400001049C0224004E1E0A11400001DF05883FAF022400791D59E2420001041040C0214002E0C0A108010410F05D80F8F32B400290DFB1253204104000010442054800426928400001047C1720FE3C0B9000E47974890D0104104000811001';
wwv_flow_imp.g_varchar2_table(196) := '128010182623800002BE0B107FBE054800F23DBE44870002082080405B011280B62C4C440001047C1720FEBC0B9000E47D84890F010410400081360224006D509884000208F82E40FCF9172001C8FF18132102082080000237099000DC44C204041040C0';
wwv_flow_imp.g_varchar2_table(197) := '7701E2F7418004C087512646041040000104D6089000AC01E14F041040C07701E2F7438004C08F71264A0410400001046E102001B881833F10400001DF0588DF170112005F469A38114000010410B84E8004E03A0C7E450001047C17207E7F044800FC19';
wwv_flow_imp.g_varchar2_table(198) := '6B22450001041040E02D011280B728F805010410F05D80F87D122001F069B48915010410400081AB0224005721F881000208F82E40FC7E099000F835DE448B0002082080402040021030F01F041040C07701E2F74D8004C0B711275E041040000104AC00';
wwv_flow_imp.g_varchar2_table(199) := '098045E0FF08208080EF02C4EF9F0009807F634EC40820800002080809002B01020820E0BD00003E0A9000F838EAC48C00020820E0BD000980F7AB00000820E0BB00F1FB294002E0E7B813350208208080E70224009EAF00848F0002BE0B10BFAF022400';
wwv_flow_imp.g_varchar2_table(200) := 'BE8E3C712380000208782D4002E0F5F0133C0208F82E40FCFE0A9000F83BF6448E00020820E0B1000980C7834FE80820E0BB00F1FB2C4002E0F3E8133B0208208080B7022400DE0E3D81238080EF02C4EFB7C0FF0F0000FFFF9EF0CDBB00000006494441';
wwv_flow_imp.g_varchar2_table(201) := '54030015ADA487B9B26D9E0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(16591148185754747863)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(16591149448700747864)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16592819747284754435)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(16592819747284754435)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16592820493660754436)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(16592820067777754435)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/class_session_section_id
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16592682926728753356)
,p_lov_name=>'CLASS_SESSION.SECTION_ID'
,p_static_id=>'class-session-section-id'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'CLASS_SESSION'
,p_return_column_name=>'SESSION_ID'
,p_display_column_name=>'SECTION_ID'
,p_default_sort_column_name=>'SECTION_ID'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:-n8oW40z5ovI6KurPDF8aISErrbAMqXs_H1VeFFYhio'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/course_course_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16592628244339750948)
,p_lov_name=>'COURSE.COURSE_NAME'
,p_static_id=>'course-course-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'COURSE'
,p_return_column_name=>'COURSE_ID'
,p_display_column_name=>'COURSE_NAME'
,p_default_sort_column_name=>'COURSE_NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:3EBd0KZqQ5G0FwczR8wSLA8FzdPN8Z6bhA3L4s094zk'
,p_created_on=>wwv_flow_imp.dz('20261123220426Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220426Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/department_dept_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16591167828203748316)
,p_lov_name=>'DEPARTMENT.DEPT_NAME'
,p_static_id=>'department-dept-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'DEPARTMENT'
,p_return_column_name=>'DEPT_ID'
,p_display_column_name=>'DEPT_NAME'
,p_default_sort_column_name=>'DEPT_NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:d-OkpIixU4BARTnIf5Te6_jTiZqqG0ExN5LDHxRGnCI'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/faculty_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16591170087868748320)
,p_lov_name=>'FACULTY.NAME'
,p_static_id=>'faculty-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'FACULTY'
,p_return_column_name=>'FACULTY_ID'
,p_display_column_name=>'NAME'
,p_default_sort_column_name=>'NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:5ozmxsCVnZZC8_EVZYuuu57Fizsuc0H5KMBRj1UPzXM'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/section_course_id
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16592646047953751736)
,p_lov_name=>'SECTION.COURSE_ID'
,p_static_id=>'section-course-id'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'SECTION'
,p_return_column_name=>'SECTION_ID'
,p_display_column_name=>'COURSE_ID'
,p_default_sort_column_name=>'COURSE_ID'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:xvKlpFhGRmiJ50POGVr8ea1t67z0CfMXR5oavE7t0Ds'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/semester_season
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16591169348364748319)
,p_lov_name=>'SEMESTER.SEASON'
,p_static_id=>'semester-season'
,p_lov_query=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select semester_id,',
'       season || '' '' || academic_year as semester_label,',
'       academic_year * 10 + decode(season, ''Spring'', 1, ''Summer'', 2, ''Fall'', 3) as sort_key',
'from   semester'))
,p_source_type=>'SQL'
,p_location=>'LOCAL'
,p_return_column_name=>'SEMESTER_ID'
,p_display_column_name=>'SEMESTER_LABEL'
,p_default_sort_column_name=>'SORT_KEY'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:Uo_nyGRSBARQL2RdwjuoJYe10rG3lTp0SrgzGl8O_1w'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261128200715Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/lovs/student_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(16592645334201751735)
,p_lov_name=>'STUDENT.NAME'
,p_static_id=>'student-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'STUDENT'
,p_return_column_name=>'STUDENT_ID'
,p_display_column_name=>'NAME'
,p_default_sort_column_name=>'NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:I-DdRaPXeXMky90f9-ai66Z8xWRiCQJfTXR49rv_F6o'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(16591149722394747884)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(16591144683579747802)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261201125125Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592698256680753392)
,p_short_name=>'Attendance Record'
,p_static_id=>'attendance'
,p_link=>'f?p=&APP_ID.:14:&SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201125125Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592678609874752463)
,p_short_name=>'Class Sessions'
,p_static_id=>'class-sessions'
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592624645153750216)
,p_short_name=>'Courses'
,p_static_id=>'courses'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592736622047754306)
,p_short_name=>'Dashboard'
,p_static_id=>'dashboard'
,p_link=>'f?p=&APP_ID.:19:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>19
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592658281663751758)
,p_short_name=>'Enrollments'
,p_static_id=>'enrollments'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592726487540754285)
,p_short_name=>'Exam Eligibility'
,p_static_id=>'exam-eligibility'
,p_link=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>18
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592605531634749448)
,p_short_name=>'Faculty'
,p_static_id=>'faculty'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592718435992754243)
,p_short_name=>'Leave Applications'
,p_static_id=>'leave-applications'
,p_link=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>16
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592641925109750975)
,p_short_name=>'Sections'
,p_static_id=>'sections'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(16592583364916748575)
,p_short_name=>'Students'
,p_static_id=>'students'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(19381009967576202884)
,p_short_name=>'Take Attendance'
,p_static_id=>'take-attendance'
,p_link=>'f?p=&APP_ID.:20:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>20
,p_created_on=>wwv_flow_imp.dz('20261201120331Z')
,p_updated_on=>wwv_flow_imp.dz('20261201120331Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(16591145560512747832)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:RRpkFWomFRPQkkM81H_a31TNkSuq29xNgPxr4A2Y_Gg'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261201112810Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(16591143927756747787)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(16591144256279747801)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261123220355Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220355Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261123220356Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261123220356Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Students'
,p_alias=>'STUDENTS'
,p_step_title=>'Students'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220401Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129110736Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592582707049748563)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592576974969748515)
,p_plug_name=>'Student'
,p_static_id=>'students'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'STUDENT'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110736Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592577072649748515)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:RP:P3_STUDENT_ID:\#STUDENT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592577072649748515
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110736Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592580823319748549)
,p_db_column_name=>'ADVISOR_ID'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Advisor'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591170087868748320)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110736Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592580419897748547)
,p_db_column_name=>'BATCH_SEMESTER_ID'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Batch Semester'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591169348364748319)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110736Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592579188086748543)
,p_db_column_name=>'DEPT_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Dept'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591167828203748316)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110735Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592579578202748544)
,p_db_column_name=>'EMAIL'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Email'
,p_column_html_expression=>'<a class="ewu-mail" href="mailto:#EMAIL#"><span class="fa fa-envelope-o"></span> #EMAIL#</a>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110610Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592578787795748541)
,p_db_column_name=>'NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592579926775748546)
,p_db_column_name=>'PHONE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Phone'
,p_column_html_expression=>'<span class="ewu-muted"><span class="fa fa-phone"></span> #PHONE#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110610Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592578356028748539)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Student ID'
,p_column_html_expression=>'<span class="ewu-id">#STUDENT_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220402Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110610Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592737306527754308)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STUDENT_ID:NAME:DEPT_ID:EMAIL:PHONE:BATCH_SEMESTER_ID:ADVISOR_ID:'
,p_sort_column_1=>'STUDENT_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592581181619748551)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592576974969748515)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:3::'
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592581855760748561)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592576974969748515)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592582272884748562)
,p_event_id=>wwv_flow_imp.id(16592581855760748561)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592576974969748515)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220403Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Student'
,p_alias=>'STUDENT'
,p_page_mode=>'MODAL'
,p_step_title=>'Student'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220358Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201160329Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592572780059748323)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16591166617922748314)
,p_plug_name=>'Student'
,p_static_id=>'student'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'STUDENT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592573196665748333)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592572780059748323)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592573626770748334)
,p_button_id=>wwv_flow_imp.id(16592573196665748333)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592574959098748336)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592572780059748323)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592574140771748335)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592572780059748323)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P3_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220403Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592574565452748335)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592572780059748323)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P3_STUDENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591169962656748320)
,p_name=>'P3_ADVISOR_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Advisor'
,p_source=>'ADVISOR_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FACULTY.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591169250427748319)
,p_name=>'P3_BATCH_SEMESTER_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Batch Semester'
,p_source=>'BATCH_SEMESTER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'SEMESTER.SEASON'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591167710223748316)
,p_name=>'P3_DEPT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Dept'
,p_source=>'DEPT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DEPARTMENT.DEPT_NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591168429858748318)
,p_name=>'P3_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_query_only=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_display_when=>'select 1 from student where student_id = :P3_STUDENT_ID'
,p_display_when_type=>'EXISTS'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_inline_help_text=>'Created automatically from the Student ID'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261129130035Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591167344322748316)
,p_name=>'P3_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Name'
,p_source=>'NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591168842361748318)
,p_name=>'P3_PHONE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Phone'
,p_source=>'PHONE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591166937317748315)
,p_name=>'P3_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>5
,p_item_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_item_source_plug_id=>wwv_flow_imp.id(16591166617922748314)
,p_prompt=>'Student ID'
,p_placeholder=>'2025-1-60-080'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>13
,p_read_only_when=>'select 1 from student where student_id = :P3_STUDENT_ID'
,p_read_only_when_type=>'EXISTS'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261128200524Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592576086969748368)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592576086969748368
,p_created_on=>wwv_flow_imp.dz('20261123220401Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220401Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592575347203748347)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16591166617922748314)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Student'
,p_static_id=>'initialize-form-student'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592575347203748347
,p_created_on=>wwv_flow_imp.dz('20261123220400Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220400Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592575754756748357)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16591166617922748314)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Student'
,p_static_id=>'process-form-student'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592575754756748357
,p_created_on=>wwv_flow_imp.dz('20261123220401Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220401Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Faculty'
,p_alias=>'FACULTY1'
,p_step_title=>'Faculty'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129110715Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592604946650749447)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592599736903749432)
,p_plug_name=>'Faculties'
,p_static_id=>'faculty'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'FACULTY'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110715Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592599836195749432)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:RP:P5_FACULTY_ID:\#FACULTY_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592599836195749432
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110715Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592602095453749440)
,p_db_column_name=>'DEPT_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Dept'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591167828203748316)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110715Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592603226279749445)
,p_db_column_name=>'DESIGNATION'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Designation'
,p_column_html_expression=>'<span class="ewu-tag">#DESIGNATION#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110702Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592602499371749442)
,p_db_column_name=>'EMAIL'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Email'
,p_column_html_expression=>'<a class="ewu-mail" href="mailto:#EMAIL#"><span class="fa fa-envelope-o"></span> #EMAIL#</a>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110702Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592601128966749437)
,p_db_column_name=>'FACULTY_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Faculty ID'
,p_column_html_expression=>'<span class="ewu-id">#FACULTY_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110702Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592601645463749439)
,p_db_column_name=>'NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592602823252749443)
,p_db_column_name=>'PHONE'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Phone'
,p_column_html_expression=>'<span class="ewu-muted"><span class="fa fa-phone"></span> #PHONE#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261129110702Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592747389140754321)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'FACULTY_ID:NAME:DEPT_ID:EMAIL:PHONE:DESIGNATION:'
,p_sort_column_1=>'FACULTY_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592603620772749446)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592599736903749432)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:5::'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592604074723749446)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592599736903749432)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592604448892749447)
,p_event_id=>wwv_flow_imp.id(16592604074723749446)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592599736903749432)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Faculty'
,p_alias=>'FACULTY'
,p_page_mode=>'MODAL'
,p_step_title=>'Faculty'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220409Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261128200804Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592595621826749427)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592591156552749421)
,p_plug_name=>'Faculty'
,p_static_id=>'faculty'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'FACULTY'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592596029742749428)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592595621826749427)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592596585014749428)
,p_button_id=>wwv_flow_imp.id(16592596029742749428)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592597829939749430)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592595621826749427)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_FACULTY_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592597028788749429)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592595621826749427)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P5_FACULTY_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592597485227749429)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592595621826749427)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P5_FACULTY_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592592221493749423)
,p_name=>'P5_DEPT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Dept'
,p_source=>'DEPT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DEPARTMENT.DEPT_NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592593472476749425)
,p_name=>'P5_DESIGNATION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Designation'
,p_source=>'DESIGNATION'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>50
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592592687114749424)
,p_name=>'P5_EMAIL'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Email'
,p_source=>'EMAIL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592591448754749422)
,p_name=>'P5_FACULTY_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>5
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Faculty ID'
,p_placeholder=>'AHB'
,p_source=>'FACULTY_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>10
,p_read_only_when=>'select 1 from faculty where faculty_id = :P5_FACULTY_ID'
,p_read_only_when_type=>'EXISTS'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261128200804Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592591816690749423)
,p_name=>'P5_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Name'
,p_source=>'NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592593078276749424)
,p_name=>'P5_PHONE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_item_source_plug_id=>wwv_flow_imp.id(16592591156552749421)
,p_prompt=>'Phone'
,p_source=>'PHONE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>20
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592599075181749431)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592599075181749431
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592598287302749430)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592591156552749421)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Faculty'
,p_static_id=>'initialize-form-faculty'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592598287302749430
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592598635779749431)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592591156552749421)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Faculty'
,p_static_id=>'process-form-faculty'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592598635779749431
,p_created_on=>wwv_flow_imp.dz('20261123220411Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220411Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Courses'
,p_alias=>'COURSES'
,p_step_title=>'Courses'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129125750Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592624036502750215)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592619712007750203)
,p_plug_name=>'Course'
,p_static_id=>'courses'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COURSE'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125750Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592619851131750203)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:RP:P7_COURSE_ID:\#COURSE_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592619851131750203
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125750Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592621189549750208)
,p_db_column_name=>'COURSE_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Course ID'
,p_column_html_expression=>'<span class="ewu-id">#COURSE_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125750Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592621531715750210)
,p_db_column_name=>'COURSE_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592621988180750211)
,p_db_column_name=>'CREDIT'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Credit'
,p_column_html_expression=>'<span class="ewu-tag">#CREDIT# cr</span>'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125750Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592622370484750213)
,p_db_column_name=>'DEPT_ID'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Dept'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591167828203748316)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592756029964754334)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'COURSE_ID:COURSE_NAME:CREDIT:DEPT_ID:'
,p_sort_column_1=>'COURSE_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592622721736750214)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592619712007750203)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:7::'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592623175297750215)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592619712007750203)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592623576460750215)
,p_event_id=>wwv_flow_imp.id(16592623175297750215)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592619712007750203)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Course'
,p_alias=>'COURSE'
,p_page_mode=>'MODAL'
,p_step_title=>'Course'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220417Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261128200830Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592615643973750199)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592612575487750195)
,p_plug_name=>'Course'
,p_static_id=>'course'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'COURSE'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592616000500750199)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592615643973750199)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592616572087750200)
,p_button_id=>wwv_flow_imp.id(16592616000500750199)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592617814961750201)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592615643973750199)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_COURSE_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592617076700750200)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592615643973750199)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P7_COURSE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592617402212750201)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592615643973750199)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P7_COURSE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592612846499750196)
,p_name=>'P7_COURSE_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>5
,p_item_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_item_source_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_prompt=>'Course ID'
,p_placeholder=>'CSE302'
,p_source=>'COURSE_ID'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>30
,p_cMaxlength=>10
,p_read_only_when=>'select 1 from course where course_id = :P7_COURSE_ID'
,p_read_only_when_type=>'EXISTS'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261128200830Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592613246604750196)
,p_name=>'P7_COURSE_NAME'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_item_source_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_prompt=>'Course Name'
,p_source=>'COURSE_NAME'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>100
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592613669498750197)
,p_name=>'P7_CREDIT'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_item_source_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_prompt=>'Credit'
,p_source=>'CREDIT'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592614017448750197)
,p_name=>'P7_DEPT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_item_source_plug_id=>wwv_flow_imp.id(16592612575487750195)
,p_prompt=>'Dept'
,p_source=>'DEPT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'DEPARTMENT.DEPT_NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592619049359750202)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592619049359750202
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592618272715750202)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592612575487750195)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Course'
,p_static_id=>'initialize-form-course'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592618272715750202
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592618610661750202)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592612575487750195)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Course'
,p_static_id=>'process-form-course'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592618610661750202
,p_created_on=>wwv_flow_imp.dz('20261123220419Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220419Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Sections'
,p_alias=>'SECTIONS'
,p_step_title=>'Sections'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592641389534750974)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592636222307750957)
,p_plug_name=>'Section'
,p_static_id=>'sections'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SECTION'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592636318136750957)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:RP:P9_SECTION_ID:\#SECTION_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592636318136750957
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592639648654750971)
,p_db_column_name=>'CAPACITY'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Capacity'
,p_column_html_expression=>'<span class="ewu-tag">#CAPACITY#</span>'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592638003009750964)
,p_db_column_name=>'COURSE_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Course'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592628244339750948)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592638418873750965)
,p_db_column_name=>'FACULTY_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Faculty'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591170087868748320)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592637633929750962)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Section ID'
,p_column_html_expression=>'<span class="ewu-id">#SECTION_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592638846775750967)
,p_db_column_name=>'SECTION_NO'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Section No'
,p_column_html_expression=>'<span class="ewu-tag">#SECTION_NO#</span>'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125829Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592639259839750968)
,p_db_column_name=>'SEMESTER_ID'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Semester'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591169348364748319)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592762653781754341)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SECTION_ID:COURSE_ID:FACULTY_ID:SECTION_NO:SEMESTER_ID:CAPACITY:'
,p_sort_column_1=>'SECTION_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592640047375750973)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592636222307750957)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:9::'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592640453477750973)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592636222307750957)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592640839268750974)
,p_event_id=>wwv_flow_imp.id(16592640453477750973)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592636222307750957)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Section'
,p_alias=>'SECTION'
,p_page_mode=>'MODAL'
,p_step_title=>'Section'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220425Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592632104712750953)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592627413377750946)
,p_plug_name=>'Section'
,p_static_id=>'section'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'SECTION'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220426Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592632561557750953)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592632104712750953)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592633013524750954)
,p_button_id=>wwv_flow_imp.id(16592632561557750953)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592634318707750955)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592632104712750953)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P9_SECTION_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592633511876750954)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592632104712750953)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P9_SECTION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592633936471750955)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592632104712750953)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P9_SECTION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592629960630750951)
,p_name=>'P9_CAPACITY'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Capacity'
,p_source=>'CAPACITY'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592628128116750948)
,p_name=>'P9_COURSE_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Course'
,p_source=>'COURSE_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'COURSE.COURSE_NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592628743010750949)
,p_name=>'P9_FACULTY_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Faculty'
,p_source=>'FACULTY_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FACULTY.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592627793235750947)
,p_name=>'P9_SECTION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Section ID'
,p_source=>'SECTION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220426Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592629135545750950)
,p_name=>'P9_SECTION_NO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Section No'
,p_source=>'SECTION_NO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592629588091750950)
,p_name=>'P9_SEMESTER_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_item_source_plug_id=>wwv_flow_imp.id(16592627413377750946)
,p_prompt=>'Semester'
,p_source=>'SEMESTER_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'SEMESTER.SEASON'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592635568326750956)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592635568326750956
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592634706760750955)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592627413377750946)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Section'
,p_static_id=>'initialize-form-section'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592634706760750955
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592635131718750956)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592627413377750946)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Section'
,p_static_id=>'process-form-section'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592635131718750956
,p_created_on=>wwv_flow_imp.dz('20261123220427Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220427Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Enrollments'
,p_alias=>'ENROLLMENTS'
,p_step_title=>'Enrollments'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129125852Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592657698842751757)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592653036659751744)
,p_plug_name=>'Enrollment'
,p_static_id=>'enrollments'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ENROLLMENT'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125852Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592653135536751744)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:RP:P11_ENROLLMENT_ID:\#ENROLLMENT_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592653135536751744
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125852Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592655902089751754)
,p_db_column_name=>'ATTENDANCE_STATUS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Attendance Status'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#ATTENDANCE_STATUS#">#ATTENDANCE_STATUS#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104738Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592655565632751753)
,p_db_column_name=>'ENROLLMENT_DATE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Enrollment Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592654488709751748)
,p_db_column_name=>'ENROLLMENT_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Enrollment ID'
,p_column_html_expression=>'<span class="ewu-id">#ENROLLMENT_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125852Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592655129239751752)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Section'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592646047953751736)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592654774323751750)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Student'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592645334201751735)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592771907434754352)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ENROLLMENT_ID:STUDENT_ID:SECTION_ID:ENROLLMENT_DATE:ATTENDANCE_STATUS:'
,p_sort_column_1=>'ENROLLMENT_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592656348107751756)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592653036659751744)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:11::'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592656788181751756)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592653036659751744)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592657197335751757)
,p_event_id=>wwv_flow_imp.id(16592656788181751756)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592653036659751744)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220435Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Enrollment'
,p_alias=>'ENROLLMENT'
,p_page_mode=>'MODAL'
,p_step_title=>'Enrollment'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220432Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201165249Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592648937312751740)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592644548404751733)
,p_plug_name=>'Enrollment'
,p_static_id=>'enrollment'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ENROLLMENT'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592649308337751740)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592648937312751740)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592649809692751741)
,p_button_id=>wwv_flow_imp.id(16592649308337751740)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592651181538751742)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592648937312751740)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592650341264751741)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592648937312751740)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P11_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220435Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592650770843751742)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592648937312751740)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P11_ENROLLMENT_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592647069865751738)
,p_name=>'P11_ATTENDANCE_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_source_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_default=>'Good'
,p_prompt=>'Attendance Status'
,p_source=>'ATTENDANCE_STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_inline_help_text=>'Updated automatically by trigger T4 as attendance is marked.'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261201165249Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592646656321751737)
,p_name=>'P11_ENROLLMENT_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_source_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_default=>'SELECT TRUNC(SYSDATE) FROM dual'
,p_item_default_type=>'SQL_QUERY'
,p_prompt=>'Enrollment Date'
,p_source=>'ENROLLMENT_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261201165249Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592644863621751734)
,p_name=>'P11_ENROLLMENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_source_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_prompt=>'Enrollment ID'
,p_source=>'ENROLLMENT_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592645957426751736)
,p_name=>'P11_SECTION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_source_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_prompt=>'Section'
,p_source=>'SECTION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'SECTION.COURSE_ID'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592645228381751735)
,p_name=>'P11_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_item_source_plug_id=>wwv_flow_imp.id(16592644548404751733)
,p_prompt=>'Student'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'STUDENT.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592652320584751743)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592652320584751743
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592651515267751742)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592644548404751733)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Enrollment'
,p_static_id=>'initialize-form-enrollment'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592651515267751742
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592651997856751743)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592644548404751733)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Enrollment'
,p_static_id=>'process-form-enrollment'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592651997856751743
,p_created_on=>wwv_flow_imp.dz('20261123220434Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220434Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Class Sessions'
,p_alias=>'CLASS-SESSIONS'
,p_step_title=>'Class Sessions'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201230633Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592678057706752462)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592671837205752444)
,p_plug_name=>'Class Session'
,p_static_id=>'class-sessions'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select SESSION_ID, SECTION_ID, SESSION_NO, SESSION_DATE, TOPIC, SESSION_TYPE, STATUS',
'  from CLASS_SESSION'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261201230633Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592671964526752444)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:RP:P13_SESSION_ID:\#SESSION_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592671964526752444
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261201230633Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592673516543752450)
,p_db_column_name=>'SECTION_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Section'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592646047953751736)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592674374052752453)
,p_db_column_name=>'SESSION_DATE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Session Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592673232061752448)
,p_db_column_name=>'SESSION_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Session ID'
,p_column_html_expression=>'<span class="ewu-id">#SESSION_ID#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125913Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592673931184752451)
,p_db_column_name=>'SESSION_NO'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Session No'
,p_column_html_expression=>'<span class="ewu-tag">#SESSION_NO#</span>'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125913Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592675124986752456)
,p_db_column_name=>'SESSION_TYPE'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Session Type'
,p_column_html_expression=>'<span class="ewu-tag">#SESSION_TYPE#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261129125913Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592675545804752457)
,p_db_column_name=>'STATUS'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Status'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#STATUS#">#STATUS#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104757Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592674720473752454)
,p_db_column_name=>'TOPIC'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Topic'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592779436436754360)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'SESSION_ID:SECTION_ID:SESSION_NO:SESSION_DATE:TOPIC:SESSION_TYPE:STATUS'
,p_sort_column_1=>'SESSION_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261201230633Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592676769976752461)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592671837205752444)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:13::'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592677160612752462)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592671837205752444)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592677537136752462)
,p_event_id=>wwv_flow_imp.id(16592677160612752462)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592671837205752444)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220442Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'Class Session'
,p_alias=>'CLASS-SESSION'
,p_page_mode=>'MODAL'
,p_step_title=>'Class Session'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220439Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201230558Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592667797872752440)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592660731627752422)
,p_plug_name=>'Class Session'
,p_static_id=>'class-session'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'CLASS_SESSION'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592668198472752440)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592667797872752440)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592668674455752440)
,p_button_id=>wwv_flow_imp.id(16592668198472752440)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592669904115752442)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592667797872752440)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P13_SESSION_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592669142057752441)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592667797872752440)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P13_SESSION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220442Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592669523361752441)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592667797872752440)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P13_SESSION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592661435604752423)
,p_name=>'P13_SECTION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Section'
,p_source=>'SECTION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'SECTION.COURSE_ID'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592662272164752424)
,p_name=>'P13_SESSION_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Session Date'
,p_source=>'SESSION_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592661086088752423)
,p_name=>'P13_SESSION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Session ID'
,p_source=>'SESSION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592661898160752424)
,p_name=>'P13_SESSION_NO'
,p_source_data_type=>'NUMBER'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Session No'
,p_source=>'SESSION_NO'
,p_display_as=>'NATIVE_NUMBER_FIELD'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592663094551752426)
,p_name=>'P13_SESSION_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Session Type'
,p_source=>'SESSION_TYPE'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592663431250752426)
,p_name=>'P13_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592662646453752425)
,p_name=>'P13_TOPIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_item_source_plug_id=>wwv_flow_imp.id(16592660731627752422)
,p_prompt=>'Topic'
,p_source=>'TOPIC'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592671151029752443)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592671151029752443
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592670357447752442)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592660731627752422)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Class Session'
,p_static_id=>'initialize-form-class-session'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592670357447752442
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592670746359752442)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592660731627752422)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Class Session'
,p_static_id=>'process-form-class-session'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592670746359752442
,p_created_on=>wwv_flow_imp.dz('20261123220441Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220441Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Attendance Record'
,p_alias=>'ATTENDANCE1'
,p_step_title=>'Attendance Record'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var AR = (function () {',
'    ''use strict'';',
'    /* Attendance Register: section heatmap built from three hidden SQL report regions',
'       (V_RC_SECTIONS, V_AR_SESSIONS, V_AR_STUDENTS). No PL/SQL. */',
'    var S = { sections: [], sectionId: null, sessions: [], students: [], filter: ''all'', sort: ''risk'', q: '''', open: false };',
'    var NAMES = { P: ''Present'', L: ''Late'', A: ''Absent'', E: ''Excused'', ''-'': ''Not marked'', C: ''Cancelled'' };',
'    var root;',
'    var esc = function (v) { return apex.util.escapeHTML(v == null ? '''' : String(v)); };',
'',
'    function rows(id) {',
'        var el = document.getElementById(id);',
'        if (!el) { return []; }',
'        return Array.prototype.map.call(el.querySelectorAll(''td[headers="J"]''), function (td) {',
'            try { return JSON.parse(td.textContent); } catch (e) { return null; }',
'        }).filter(Boolean);',
'    }',
'    function refresh(id) {',
'        return new Promise(function (resolve) {',
'            apex.jQuery(''#'' + id).one(''apexafterrefresh'', function () { resolve(rows(id)); });',
'            apex.region(id).refresh();',
'        });',
'    }',
'    function band(p, s) {',
'        if (p == null) { return ''none''; }',
'        return p < s.min ? ''bad'' : (p < s.warn ? ''warn'' : ''good'');',
'    }',
'    function initials(n) {',
'        var p = String(n).replace(/^(Md\.?|Dr\.?)\s+/i, '''').trim().split(/\s+/);',
'        return ((p[0] || ''?'')[0] + (p.length > 1 ? p[p.length - 1][0] : '''')).toUpperCase();',
'    }',
'    function trend(s) {',
'        var held = s.cells.split('''').filter(function (c) { return ''PLAE''.indexOf(c) > -1; });',
'        if (held.length < 6) { return { k: ''flat'', t: ''Not enough classes yet'' }; }',
'        var last = held.slice(-4), got = last.filter(function (c) { return c !== ''A''; }).length;',
'        var recent = got / last.length * 100;',
'        if (recent >= s.pct + 8) { return { k: ''up'', t: ''Improving: '' + got + '' of the last 4 classes attended'' }; }',
'        if (recent <= s.pct - 8) { return { k: ''down'', t: ''Slipping: '' + got + '' of the last 4 classes attended'' }; }',
'        return { k: ''flat'', t: ''Steady: '' + got + '' of the last 4 classes attended'' };',
'    }',
'    function ring(p, b) {',
'        var r = 17, c = 2 * Math.PI * r, v = Math.max(0, Math.min(100, p || 0));',
'        return ''<svg class="ar-ring ar-ring--'' + b + ''" viewBox="0 0 44 44" aria-hidden="true">'' +',
'            ''<circle cx="22" cy="22" r="'' + r + ''" class="ar-ring-bg"></circle>'' +',
'            ''<circle cx="22" cy="22" r="'' + r + ''" class="ar-ring-val" stroke-dasharray="'' + (c * v / 100).toFixed(1) + '' '' + c.toFixed(1) + ''"></circle>'' +',
unistr('            ''</svg><span class="ar-ring-txt">'' + (p == null ? ''\2013'' : Math.round(p)) + ''<small>%</small></span>'';'),
'    }',
'',
'    /* ---------- section switcher ---------- */',
'    function current() { return S.sections.filter(function (x) { return x.id === S.sectionId; })[0]; }',
'    function renderSwitch() {',
'        var c = current();',
'        var box = root.querySelector(''.ar-switch'');',
'        var list = S.sections.filter(function (x) {',
'            var q = (S.switchQ || '''').toLowerCase();',
'            return !q || (x.course + '' '' + x.name + '' '' + x.faculty).toLowerCase().indexOf(q) > -1;',
'        });',
'        box.innerHTML =',
'            ''<button type="button" class="ar-switch-btn" data-act="switch" aria-expanded="'' + S.open + ''">'' +',
'            (c ? ''<span class="ar-switch-code">'' + esc(c.course) + ''<em>Sec '' + esc(c.sec) + ''</em></span>'' +',
unistr('                 ''<span class="ar-switch-name">'' + esc(c.name) + '' \00B7 '' + esc(c.faculty) + ''</span>'''),
'               : ''<span class="ar-switch-name">Choose a section to open its register</span>'') +',
'            ''<span class="fa fa-chevron-down" aria-hidden="true"></span></button>'' +',
'            (S.open ? ''<div class="ar-switch-panel"><input type="search" class="ar-switch-q" placeholder="Search course, name or faculty" value="'' + esc(S.switchQ || '''') + ''">'' +',
'                ''<div class="ar-switch-list">'' + list.map(function (x) {',
'                    var b = x.avg == null ? ''none'' : (x.avg < 70 ? ''bad'' : (x.avg < 80 ? ''warn'' : ''good''));',
'                    return ''<button type="button" class="ar-opt'' + (x.id === S.sectionId ? '' is-on'' : '''') + ''" data-sec="'' + esc(x.id) + ''">'' +',
'                        ''<span class="ar-opt-code">'' + esc(x.course) + '' <em>'' + esc(x.sec) + ''</em></span>'' +',
unistr('                        ''<span class="ar-opt-name">'' + esc(x.name) + ''<small>'' + esc(x.faculty) + '' \00B7 '' + esc(x.enrolled) + '' students</small></span>'' +'),
unistr('                        ''<span class="ar-opt-avg ar-opt-avg--'' + b + ''">'' + (x.avg == null ? ''\2013'' : esc(x.avg) + ''%'') + ''</span>'' +'),
'                        (x.risk ? ''<span class="ar-opt-risk" title="Not eligible">'' + esc(x.risk) + ''</span>'' : ''<span></span>'') + ''</button>'';',
'                }).join('''') + (list.length ? '''' : ''<p class="ar-muted">No section matches.</p>'') + ''</div></div>'' : '''');',
'        if (S.open) { var q = box.querySelector(''.ar-switch-q''); q.focus(); q.setSelectionRange(q.value.length, q.value.length); }',
'    }',
'',
'    /* ---------- register ---------- */',
'    function counts() {',
'        var c = { all: S.students.length, bad: 0, warn: 0, late: 0 };',
'        S.students.forEach(function (s) {',
'            var b = band(s.pct, s);',
'            if (b === ''bad'') { c.bad += 1; } else if (b === ''warn'') { c.warn += 1; }',
'            if (s.l >= 2) { c.late += 1; }',
'        });',
'        return c;',
'    }',
'    function visible() {',
'        var q = S.q.toLowerCase();',
'        var list = S.students.filter(function (s) {',
'            var b = band(s.pct, s);',
'            if (S.filter === ''bad'' && b !== ''bad'') { return false; }',
'            if (S.filter === ''warn'' && b !== ''warn'') { return false; }',
'            if (S.filter === ''late'' && s.l < 2) { return false; }',
'            return !q || s.name.toLowerCase().indexOf(q) > -1 || s.sid.indexOf(q) > -1;',
'        });',
'        var by = {',
'            risk: function (a, b) { return (a.pct == null ? 999 : a.pct) - (b.pct == null ? 999 : b.pct) || a.name.localeCompare(b.name); },',
'            name: function (a, b) { return a.name.localeCompare(b.name); },',
'            absent: function (a, b) { return b.a - a.a || a.name.localeCompare(b.name); },',
'            late: function (a, b) { return b.l - a.l || a.name.localeCompare(b.name); }',
'        };',
'        return list.sort(by[S.sort]);',
'    }',
'    function snapshot() {',
'        var held = S.sessions.filter(function (x) { return x.status !== ''Cancelled'' && x.turnout != null; });',
'        var avg = S.students.length ? S.students.reduce(function (t, s) { return t + (s.pct || 0); }, 0) / S.students.length : 0;',
'        var worst = held.slice().sort(function (a, b) { return a.turnout - b.turnout; })[0];',
'        var c = counts();',
'        var tiles = [',
'            [''fa-line-chart'', avg.toFixed(1) + ''%'', ''Class average'', band(avg, S.students[0] || { min: 70, warn: 80 })],',
'            [''fa-calendar-check-o'', held.length, ''Classes held'' + (S.sessions.length > held.length ? '' ('' + (S.sessions.length - held.length) + '' cancelled)'' : ''''), ''navy''],',
unistr('            [''fa-exclamation-triangle'', c.bad, ''Not eligible \00B7 '' + c.warn + '' on warning'', c.bad ? ''bad'' : ''good''],'),
unistr('            [''fa-arrow-down'', worst ? worst.turnout + ''%'' : ''\2013'', worst ? ''Lowest turnout: '' + worst.d + '' '' + worst.m + '' (#'' + worst.no + '')'' : ''Lowest turnout'', ''warn'']'),
'        ];',
'        return ''<div class="ar-snap">'' + tiles.map(function (t) {',
'            return ''<div class="ar-tile ar-tile--'' + t[3] + ''"><span class="fa '' + t[0] + ''" aria-hidden="true"></span><div><b>'' + esc(t[1]) + ''</b><small>'' + esc(t[2]) + ''</small></div></div>'';',
'        }).join('''') + ''</div>'';',
'    }',
'    function toolbar() {',
'        var c = counts();',
'        var chips = [[''all'', ''Everyone'', c.all], [''bad'', ''Not eligible'', c.bad], [''warn'', ''Warning'', c.warn], [''late'', ''Late 2+ times'', c.late]];',
'        return ''<div class="ar-tools"><div class="ar-chips" role="tablist">'' + chips.map(function (x) {',
'            return ''<button type="button" role="tab" class="ar-chip ar-chip--'' + x[0] + (S.filter === x[0] ? '' is-on'' : '''') + ''" data-filter="'' + x[0] + ''" aria-selected="'' + (S.filter === x[0]) + ''">'' +',
'                esc(x[1]) + ''<span>'' + x[2] + ''</span></button>'';',
'        }).join('''') + ''</div>'' +',
'            ''<div class="ar-tools-right"><input type="search" class="ar-q" placeholder="Find a student" value="'' + esc(S.q) + ''">'' +',
'            ''<label class="ar-sort">Sort <select class="ar-sort-sel">'' +',
'            [[''risk'', ''Lowest attendance first''], [''name'', ''Name''], [''absent'', ''Most absences''], [''late'', ''Most lates'']].map(function (o) {',
'                return ''<option value="'' + o[0] + ''"'' + (S.sort === o[0] ? '' selected'' : '''') + ''>'' + o[1] + ''</option>'';',
'            }).join('''') + ''</select></label></div></div>'';',
'    }',
'    function matrix() {',
'        var ses = S.sessions;',
'        var months = [];',
'        ses.forEach(function (x) { var l = months[months.length - 1]; if (l && l.m === x.m) { l.n += 1; } else { months.push({ m: x.m, n: 1 }); } });',
'        var cols = ''grid-template-columns: var(--ar-left) repeat('' + ses.length + '', var(--ar-cell)) var(--ar-right);'';',
'        var head =',
'            ''<div class="ar-row ar-row--months" style="'' + cols + ''"><div class="ar-left ar-head-left">Student</div>'' +',
'            months.map(function (m) { return ''<div class="ar-month" style="grid-column: span '' + m.n + ''">'' + esc(m.m) + ''</div>''; }).join('''') +',
unistr('            ''<div class="ar-right ar-head-right">Absent \00B7 Late</div></div>'' +'),
'            ''<div class="ar-row ar-row--pulse" style="'' + cols + ''"><div class="ar-left ar-pulse-label">Class turnout</div>'' +',
'            ses.map(function (x, i) {',
'                if (x.status === ''Cancelled'') { return ''<div class="ar-pulse ar-pulse--c" data-col="'' + i + ''" title="Class #'' + x.no + '' cancelled"><i style="height:100%"></i></div>''; }',
'                var t = x.turnout == null ? 0 : x.turnout;',
'                var b = t < 70 ? ''bad'' : (t < 85 ? ''warn'' : ''good'');',
unistr('                return ''<div class="ar-pulse ar-pulse--'' + b + ''" data-col="'' + i + ''" title="Class #'' + x.no + '' \00B7 '' + esc(x.d + '' '' + x.m) + '': '' + t + ''% attended"><i style="height:'' + Math.max(6, t) + ''%"></i></div>'';'),
'            }).join('''') + ''<div class="ar-right"></div></div>'' +',
'            ''<div class="ar-row ar-row--days" style="'' + cols + ''"><div class="ar-left"></div>'' +',
'            ses.map(function (x, i) {',
'                return ''<div class="ar-day'' + (x.today === ''Y'' ? '' is-today'' : '''') + (x.type === ''Lab'' ? '' is-lab'' : '''') + ''" data-col="'' + i + ''"><b>'' + esc(x.d) + ''</b><small>'' + esc(x.dow.slice(0, 2)) + ''</small></div>'';',
'            }).join('''') + ''<div class="ar-right"></div></div>'';',
'        var list = visible();',
'        var body = list.map(function (s) {',
'            var b = band(s.pct, s), tr = trend(s);',
'            var notes = {}; (s.notes || []).forEach(function (n) { notes[n.n] = n.r; });',
'            return ''<div class="ar-row ar-row--student ar-row--'' + b + ''" style="'' + cols + ''">'' +',
'                ''<div class="ar-left ar-who">'' +',
'                ''<span class="ar-ring-wrap" title="'' + (s.pct == null ? ''No classes yet'' : s.pct + ''% attendance'') + ''">'' + ring(s.pct, b) + ''</span>'' +',
'                ''<span class="ar-name"><b>'' + esc(s.name) + ''</b><small>'' + esc(s.sid) + ''</small></span>'' +',
'                ''<span class="ar-trend ar-trend--'' + tr.k + ''" title="'' + esc(tr.t) + ''"><span class="fa '' +',
'                (tr.k === ''up'' ? ''fa-arrow-up'' : (tr.k === ''down'' ? ''fa-arrow-down'' : ''fa-minus'')) + ''" aria-hidden="true"></span></span></div>'' +',
'                s.cells.split('''').map(function (c, i) {',
'                    var x = ses[i] || {};',
'                    var note = notes[x.no];',
'                    return ''<button type="button" class="ar-cell ar-cell--'' + (c === ''-'' ? ''N'' : c) + (x.today === ''Y'' ? '' is-today'' : '''') + (note ? '' has-note'' : '''') +',
'                        ''" data-sid="'' + esc(s.sid) + ''" data-col="'' + i + ''" aria-label="'' + esc(s.name + '', class '' + x.no + '', '' + NAMES[c]) + ''">'' +',
'                        (c === ''-'' || c === ''C'' ? '''' : c) + ''</button>'';',
'                }).join('''') +',
'                ''<div class="ar-right ar-tally"><span class="ar-tally-a">'' + s.a + ''</span><span class="ar-tally-l">'' + s.l + ''</span>'' +',
'                (s.elig === ''Not Eligible'' ? ''<span class="ar-flag">Not eligible</span>'' : '''') + ''</div></div>'';',
'        }).join('''');',
'        return ''<div class="ar-matrix-wrap"><div class="ar-matrix">'' + head +',
'            (body || ''<p class="ar-muted ar-empty-row">No student matches this view.</p>'') + ''</div></div>'';',
'    }',
'    function legend() {',
'        return ''<div class="ar-legend">'' + [''P'', ''L'', ''A'', ''E'', ''N'', ''C''].map(function (k) {',
'            return ''<span><i class="ar-cell ar-cell--'' + k + '' ar-cell--mini">'' + (k === ''N'' || k === ''C'' ? '''' : k) + ''</i>'' + (k === ''N'' ? ''Not marked'' : NAMES[k]) + ''</span>'';',
'        }).join('''') + ''<span><i class="ar-cell ar-cell--L has-note ar-cell--mini">L</i>Has a reason</span>'' +',
unistr('            ''<span class="ar-legend-sep">Bars on top: share of the class that attended \00B7 Arrow: last 4 classes vs. overall</span></div>'';'),
'    }',
'    function renderBoard() {',
'        var box = root.querySelector(''.ar-board'');',
'        if (!S.sectionId) {',
'            box.innerHTML = ''<div class="ar-empty"><span class="fa fa-th" aria-hidden="true"></span><h3>Open a section\''s register</h3>'' +',
'                ''<p>Pick a section above to see every student\''s attendance class by class, who is at risk, and which classes were poorly attended.</p></div>'';',
'            return;',
'        }',
'        if (!S.sessions.length) {',
'            box.innerHTML = ''<div class="ar-empty"><span class="fa fa-calendar-o" aria-hidden="true"></span><h3>No classes yet</h3><p>This section has no class sessions.</p></div>'';',
'            return;',
'        }',
'        box.innerHTML = snapshot() + toolbar() + matrix() + legend();',
'    }',
'    function popover(cell) {',
'        closePop();',
'        var s = S.students.filter(function (x) { return x.sid === cell.dataset.sid; })[0];',
'        var x = S.sessions[+cell.dataset.col];',
'        if (!s || !x) { return; }',
'        var c = s.cells.charAt(+cell.dataset.col);',
'        var note = (s.notes || []).filter(function (n) { return n.n === x.no; })[0];',
'        var pop = document.createElement(''div'');',
'        pop.className = ''ar-pop'';',
'        pop.setAttribute(''role'', ''dialog'');',
'        pop.innerHTML = ''<div class="ar-pop-top"><span class="ar-cell ar-cell--'' + (c === ''-'' ? ''N'' : c) + '' ar-cell--mini">'' + (c === ''-'' || c === ''C'' ? '''' : c) + ''</span>'' +',
'            ''<b>'' + esc(NAMES[c]) + ''</b><button type="button" class="ar-pop-x" aria-label="Close">&times;</button></div>'' +',
'            ''<div class="ar-pop-name">'' + esc(s.name) + '' <small>'' + esc(s.sid) + ''</small></div>'' +',
unistr('            ''<div class="ar-pop-meta">Class #'' + esc(x.no) + '' \00B7 '' + esc(x.type) + ''<br>'' + esc(x.full) + (x.topic ? ''<br><i>'' + esc(x.topic) + ''</i>'' : '''') + ''</div>'' +'),
'            (note ? ''<div class="ar-pop-note"><span class="fa fa-comment-o" aria-hidden="true"></span> '' + esc(note.r) + ''</div>'' : '''') +',
unistr('            ''<div class="ar-pop-foot">Class turnout '' + (x.turnout == null ? ''\2013'' : x.turnout + ''%'') + ''</div>'';'),
'        document.body.appendChild(pop);',
'        var r = cell.getBoundingClientRect();',
'        var left = Math.min(window.innerWidth - pop.offsetWidth - 12, Math.max(12, r.left + r.width / 2 - pop.offsetWidth / 2));',
'        var top = r.bottom + 8 + pop.offsetHeight > window.innerHeight ? r.top - pop.offsetHeight - 8 : r.bottom + 8;',
'        pop.style.left = left + ''px'';',
'        pop.style.top = (top + window.scrollY) + ''px'';',
'        pop.querySelector(''.ar-pop-x'').focus();',
'    }',
'    function closePop() { var p = document.querySelector(''.ar-pop''); if (p) { p.remove(); } }',
'',
'    /* ---------- data ---------- */',
'    function load(id) {',
'        S.sectionId = id; S.open = false; S.filter = ''all''; S.q = '''';',
'        apex.item(''P14_SECTION'').setValue(id);',
'        renderSwitch();',
unistr('        root.querySelector(''.ar-board'').innerHTML = ''<div class="ar-empty"><span class="fa fa-spinner fa-anim-spin" aria-hidden="true"></span><p>Loading register\2026</p></div>'';'),
'        return Promise.all([refresh(''ar_data_sessions''), refresh(''ar_data_students'')]).then(function (d) {',
'            S.sessions = d[0];',
'            S.students = d[1];',
'            renderBoard();',
'        });',
'    }',
'',
'    function bind() {',
'        root.addEventListener(''click'', function (e) {',
'            var t = e.target.closest(''[data-act],[data-sec],[data-filter],.ar-cell[data-sid]'');',
'            if (!t) { return; }',
'            if (t.dataset.act === ''switch'') { S.open = !S.open; renderSwitch(); }',
'            else if (t.dataset.sec) { load(t.dataset.sec); }',
'            else if (t.dataset.filter) { S.filter = t.dataset.filter; renderBoard(); }',
'            else if (t.dataset.sid) { e.stopPropagation(); popover(t); }',
'        });',
'        root.addEventListener(''input'', function (e) {',
'            if (e.target.classList.contains(''ar-switch-q'')) { S.switchQ = e.target.value; renderSwitch(); }',
'            else if (e.target.classList.contains(''ar-q'')) {',
'                S.q = e.target.value; var pos = e.target.selectionStart;',
'                renderBoard(); var q = root.querySelector(''.ar-q''); q.focus(); q.setSelectionRange(pos, pos);',
'            }',
'        });',
'        root.addEventListener(''change'', function (e) {',
'            if (e.target.classList.contains(''ar-sort-sel'')) { S.sort = e.target.value; renderBoard(); }',
'        });',
'        root.addEventListener(''mouseover'', function (e) {',
'            var c = e.target.closest(''[data-col]'');',
'            root.querySelectorAll(''.is-col'').forEach(function (x) { x.classList.remove(''is-col''); });',
'            if (c) { root.querySelectorAll(''[data-col="'' + c.dataset.col + ''"]'').forEach(function (x) { x.classList.add(''is-col''); }); }',
'        });',
'        document.addEventListener(''click'', function (e) {',
'            // composedPath() is fixed at dispatch, so it still works after a re-render detached the target',
'            var path = e.composedPath ? e.composedPath() : [];',
'            var inside = function (cls) { return path.some(function (n) { return n.classList && n.classList.contains(cls); }); };',
'            if (inside(''ar-pop-x'') || (!inside(''ar-pop'') && !inside(''ar-cell''))) { closePop(); }',
'            if (S.open && !inside(''ar-switch'')) { S.open = false; renderSwitch(); }',
'        });',
'        document.addEventListener(''keydown'', function (e) {',
'            if (e.key === ''Escape'') { closePop(); if (S.open) { S.open = false; renderSwitch(); } }',
'        });',
'        window.addEventListener(''scroll'', closePop, { passive: true });',
'    }',
'',
'    function init() {',
'        root = document.getElementById(''ar-app'');',
'        if (!root) { return; }',
'        root.innerHTML = ''<div class="ar-switch"></div><div class="ar-board"></div>'';',
'        S.sections = rows(''ar_data_sections'');',
'        bind();',
'        var keep = apex.item(''P14_SECTION'').getValue();',
'        if (keep && S.sections.some(function (x) { return x.id === keep; })) { load(keep); }',
'        else { renderSwitch(); renderBoard(); }',
'    }',
'    return { init: init };',
'})();',
''))
,p_javascript_code_onload=>'AR.init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* Attendance Register (page 14) */',
'#ar-app { --navy:#1F3A5F; --gold:#C9A227; --ink:#1D2939; --mute:#667085; --line:#E4E7EC;',
'  --P:#2E9E5B; --L:#E0A100; --A:#D92D20; --E:#2563EB; --N:#D0D5DD;',
'  --ar-left: 300px; --ar-right: 150px; --ar-cell: 28px; color:var(--ink); margin-bottom:24px; }',
'#ar-app .ar-muted { color:var(--mute); margin:8px 0; }',
'.ar-switch { position:relative; max-width:640px; margin-bottom:16px; }',
'.ar-switch-btn { width:100%; display:flex; align-items:center; gap:14px; padding:14px 18px; background:#fff; border:1px solid var(--line);',
'  border-radius:14px; cursor:pointer; text-align:left; box-shadow:0 1px 2px rgba(16,24,40,.05); font:inherit; color:inherit; }',
'.ar-switch-btn:hover, .ar-switch-btn[aria-expanded="true"] { border-color:var(--navy); box-shadow:0 0 0 3px rgba(31,58,95,.12); }',
'.ar-switch-code { font-size:22px; font-weight:800; color:var(--navy); white-space:nowrap; }',
'.ar-switch-code em { font-style:normal; font-size:12px; font-weight:700; color:#8A6100; background:#FFF6D6; border-radius:999px; padding:2px 8px; margin-left:8px; vertical-align:middle; }',
'.ar-switch-name { flex:1; color:var(--mute); }',
'.ar-switch-btn .fa { color:var(--navy); }',
'.ar-switch-panel { position:absolute; z-index:20; top:calc(100% + 6px); left:0; right:0; background:#fff; border:1px solid var(--line); border-radius:14px;',
'  box-shadow:0 16px 40px rgba(16,24,40,.16); padding:10px; }',
'.ar-switch-q { width:100%; height:38px; border:1px solid var(--line); border-radius:10px; padding:0 12px; font:inherit; margin-bottom:8px; }',
'.ar-switch-list { max-height:340px; overflow:auto; display:flex; flex-direction:column; gap:2px; }',
'.ar-opt { display:grid; grid-template-columns:110px 1fr 64px 28px; gap:10px; align-items:center; padding:9px 10px; border:0; background:none; border-radius:10px;',
'  text-align:left; cursor:pointer; font:inherit; color:inherit; }',
'.ar-opt:hover, .ar-opt:focus-visible { background:#F2F5F9; outline:none; }',
'.ar-opt.is-on { background:#EAF0F8; }',
'.ar-opt-code { font-weight:800; color:var(--navy); }',
'.ar-opt-code em { font-style:normal; color:var(--mute); font-weight:600; }',
'.ar-opt-name small { display:block; color:var(--mute); font-size:12px; }',
'.ar-opt-avg { font-weight:700; text-align:right; }',
'.ar-opt-avg--good { color:var(--P); } .ar-opt-avg--warn { color:#B07A00; } .ar-opt-avg--bad { color:var(--A); }',
'.ar-opt-risk { width:24px; height:24px; border-radius:50%; background:#FDECEA; color:var(--A); font-weight:800; font-size:12px; display:grid; place-items:center; }',
'.ar-empty { text-align:center; padding:56px 20px; background:#fff; border:1px dashed var(--line); border-radius:16px; color:var(--mute); }',
'.ar-empty .fa { font-size:34px; color:var(--navy); opacity:.5; }',
'.ar-empty h3 { color:var(--ink); margin:12px 0 6px; font-size:18px; }',
'.ar-snap { display:grid; grid-template-columns:repeat(4,minmax(0,1fr)); gap:12px; margin-bottom:14px; }',
'.ar-tile { display:flex; align-items:center; gap:12px; background:#fff; border:1px solid var(--line); border-radius:14px; padding:14px 16px; }',
'.ar-tile .fa { width:40px; height:40px; border-radius:12px; display:grid; place-items:center; font-size:16px; background:#EEF2F7; color:var(--navy); flex:none; }',
'.ar-tile b { display:block; font-size:22px; line-height:1.1; }',
'.ar-tile small { color:var(--mute); font-size:12px; }',
'.ar-tile--good .fa { background:#E7F5EC; color:var(--P); }',
'.ar-tile--warn .fa { background:#FFF4D6; color:#B07A00; }',
'.ar-tile--bad .fa { background:#FDECEA; color:var(--A); }',
'.ar-tile--bad b { color:var(--A); }',
'.ar-tools { display:flex; flex-wrap:wrap; gap:10px; justify-content:space-between; align-items:center; margin-bottom:10px; }',
'.ar-chips { display:flex; flex-wrap:wrap; gap:6px; }',
'.ar-chip { display:inline-flex; align-items:center; gap:8px; padding:7px 12px; border-radius:999px; border:1px solid var(--line); background:#fff;',
'  cursor:pointer; font:inherit; font-size:13px; font-weight:600; color:var(--ink); }',
'.ar-chip span { min-width:22px; padding:1px 7px; border-radius:999px; background:#EEF2F7; font-size:12px; text-align:center; }',
'.ar-chip.is-on { background:var(--navy); color:#fff; border-color:var(--navy); }',
'.ar-chip.is-on span { background:rgba(255,255,255,.2); }',
'.ar-chip--bad span { background:#FDECEA; color:var(--A); } .ar-chip--warn span { background:#FFF4D6; color:#8A6100; } .ar-chip--late span { background:#FFF4D6; color:#8A6100; }',
'.ar-tools-right { display:flex; gap:10px; align-items:center; }',
'.ar-q { height:36px; border:1px solid var(--line); border-radius:10px; padding:0 12px; font:inherit; min-width:200px; }',
'.ar-sort { font-size:13px; color:var(--mute); display:flex; gap:6px; align-items:center; }',
'.ar-sort-sel { height:36px; border:1px solid var(--line); border-radius:10px; padding:0 8px; font:inherit; color:var(--ink); background:#fff; }',
'.ar-matrix-wrap { background:#fff; border:1px solid var(--line); border-radius:16px; overflow:auto; max-height:70vh; }',
'.ar-matrix { display:inline-block; min-width:100%; }',
'.ar-row { display:grid; align-items:center; column-gap:3px; }',
'.ar-left { position:sticky; left:0; z-index:2; background:inherit; padding:0 12px; }',
'.ar-right { position:sticky; right:0; z-index:2; background:inherit; padding:0 12px; }',
'.ar-row--months, .ar-row--pulse, .ar-row--days { position:sticky; z-index:3; background:#F8FAFC; }',
'.ar-row--months { top:0; height:28px; font-size:11px; font-weight:800; letter-spacing:.08em; text-transform:uppercase; color:var(--mute); }',
'.ar-row--pulse { top:28px; height:46px; }',
'.ar-row--days { top:74px; height:38px; border-bottom:1px solid var(--line); }',
'.ar-head-left, .ar-head-right { font-size:11px; }',
'.ar-head-right { text-align:right; }',
'.ar-month { border-left:2px solid var(--line); padding-left:6px; }',
'.ar-pulse-label { font-size:11px; color:var(--mute); }',
'.ar-pulse { height:38px; display:flex; align-items:flex-end; justify-content:center; border-radius:4px; }',
'.ar-pulse i { display:block; width:14px; border-radius:4px 4px 2px 2px; background:var(--P); opacity:.85; }',
'.ar-pulse--warn i { background:var(--L); } .ar-pulse--bad i { background:var(--A); }',
'.ar-pulse--c i { background:repeating-linear-gradient(45deg,#D0D5DD 0 3px,transparent 3px 6px); opacity:1; }',
'.ar-day { text-align:center; line-height:1.05; border-radius:6px; padding:2px 0; }',
'.ar-day b { display:block; font-size:12px; }',
'.ar-day small { font-size:10px; color:var(--mute); }',
'.ar-day.is-lab b { color:var(--E); }',
'.ar-day.is-today { background:var(--gold); color:#fff; } .ar-day.is-today small { color:#fff; }',
'.is-col.ar-day, .is-col.ar-pulse { background:#EAF0F8; }',
'.ar-row--student { min-height:54px; background:#fff; border-bottom:1px solid #F0F2F5; }',
'.ar-row--student:nth-of-type(even) { background:#FBFCFE; }',
'.ar-row--student:hover { background:#F4F7FB; }',
'.ar-row--bad .ar-who { box-shadow:inset 3px 0 0 var(--A); }',
'.ar-who { display:grid; grid-template-columns:44px 1fr 24px; align-items:center; gap:10px; height:100%; }',
'.ar-ring-wrap { position:relative; width:44px; height:44px; }',
'.ar-ring { width:44px; height:44px; transform:rotate(-90deg); }',
'.ar-ring-bg { fill:none; stroke:#EEF2F7; stroke-width:5; }',
'.ar-ring-val { fill:none; stroke-width:5; stroke-linecap:round; }',
'.ar-ring--good .ar-ring-val { stroke:var(--P); } .ar-ring--warn .ar-ring-val { stroke:var(--L); } .ar-ring--bad .ar-ring-val { stroke:var(--A); } .ar-ring--none .ar-ring-val { stroke:var(--N); }',
'.ar-ring-txt { position:absolute; inset:0; display:flex; align-items:center; justify-content:center; font-size:12px; font-weight:800; }',
'.ar-ring-txt small { font-size:8px; font-weight:700; margin-left:1px; }',
'.ar-name b { display:block; font-size:14px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }',
'.ar-name small { font-family:ui-monospace,Consolas,monospace; color:var(--mute); font-size:11px; }',
'.ar-trend { width:24px; height:24px; border-radius:50%; display:grid; place-items:center; font-size:11px; }',
'.ar-trend--up { background:#E7F5EC; color:var(--P); } .ar-trend--down { background:#FDECEA; color:var(--A); } .ar-trend--flat { background:#F2F4F7; color:var(--mute); }',
'.ar-cell { width:24px; height:24px; margin:0 auto; border-radius:7px; border:0; padding:0; display:grid; place-items:center; font:700 11px/1 inherit;',
'  cursor:pointer; position:relative; transition:transform .08s; }',
'.ar-cell:hover, .ar-cell:focus-visible { transform:scale(1.22); outline:2px solid var(--navy); outline-offset:1px; z-index:1; }',
'.ar-cell--P { background:#DDF2E5; color:#1B6E3E; }',
'.ar-cell--L { background:#FFE9A8; color:#7A5300; }',
'.ar-cell--A { background:var(--A); color:#fff; }',
'.ar-cell--E { background:#DCE7FD; color:#1D4ED8; }',
'.ar-cell--N { background:#fff; box-shadow:inset 0 0 0 2px var(--N); }',
'.ar-cell--C { background:repeating-linear-gradient(45deg,#EAECF0 0 3px,#fff 3px 6px); cursor:default; }',
'.ar-cell.has-note::after { content:''''; position:absolute; top:-2px; right:-2px; width:8px; height:8px; border-radius:50%; background:var(--navy); border:2px solid #fff; }',
'.ar-cell.is-today { box-shadow:0 0 0 2px var(--gold); }',
'.is-col.ar-cell { box-shadow:0 0 0 2px rgba(31,58,95,.25); }',
'.ar-tally { display:flex; justify-content:flex-end; align-items:center; gap:6px; font-weight:800; font-size:13px; }',
'.ar-tally-a { color:var(--A); min-width:20px; text-align:center; }',
'.ar-tally-l { color:#B07A00; min-width:20px; text-align:center; }',
'.ar-tally-a::after { content:''A''; font-size:9px; margin-left:1px; opacity:.7; } .ar-tally-l::after { content:''L''; font-size:9px; margin-left:1px; opacity:.7; }',
'.ar-flag { font-size:10px; font-weight:800; text-transform:uppercase; letter-spacing:.04em; color:#fff; background:var(--A); border-radius:999px; padding:2px 7px; white-space:nowrap; }',
'.ar-empty-row { padding:24px; }',
'.ar-legend { display:flex; flex-wrap:wrap; gap:14px; align-items:center; margin-top:10px; font-size:12px; color:var(--mute); }',
'.ar-legend span { display:inline-flex; align-items:center; gap:6px; }',
'.ar-cell--mini { width:18px; height:18px; border-radius:5px; font-size:10px; cursor:default; margin:0; }',
'.ar-legend-sep { margin-left:auto; }',
'.ar-pop { position:absolute; z-index:1000; width:260px; background:#fff; border:1px solid var(--line, #E4E7EC); border-radius:14px; padding:12px 14px;',
'  box-shadow:0 18px 40px rgba(16,24,40,.18); font-size:13px; color:#1D2939; }',
'.ar-pop-top { display:flex; align-items:center; gap:8px; margin-bottom:6px; }',
'.ar-pop-top b { flex:1; font-size:15px; }',
'.ar-pop-x { border:0; background:none; font-size:20px; line-height:1; cursor:pointer; color:#667085; }',
'.ar-pop-name { font-weight:700; } .ar-pop-name small { color:#667085; font-weight:500; font-family:ui-monospace,Consolas,monospace; }',
'.ar-pop-meta { color:#667085; margin:6px 0; line-height:1.45; }',
'.ar-pop-note { background:#FFF8E1; border-radius:10px; padding:8px 10px; color:#7A5300; margin:6px 0; }',
'.ar-pop-foot { font-size:12px; color:#667085; border-top:1px solid #F0F2F5; padding-top:6px; }',
'#ar_data_sections, #ar_data_sessions, #ar_data_students { display:none; }',
'@media (max-width:900px) { .ar-snap { grid-template-columns:repeat(2,minmax(0,1fr)); } #ar-app { --ar-left:220px; --ar-right:96px; } .ar-trend { display:none; } .ar-who { grid-template-columns:44px 1fr; } }',
''))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201163500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366662552876476939)
,p_name=>'AR Data Sections'
,p_static_id=>'ar_data_sections'
,p_region_name=>'ar_data_sections'
,p_template=>3374665444246510938
,p_display_sequence=>6
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_rc_sections ORDER BY course_id, section_no'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366662693444476940)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366662702677476941)
,p_name=>'AR Data Sessions'
,p_static_id=>'ar_data_sessions'
,p_region_name=>'ar_data_sessions'
,p_template=>3374665444246510938
,p_display_sequence=>6
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_ar_sessions WHERE section_id = :P14_SECTION ORDER BY session_no'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P14_SECTION'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366662873699476942)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366662909006476943)
,p_name=>'AR Data Students'
,p_static_id=>'ar_data_students'
,p_region_name=>'ar_data_students'
,p_template=>3374665444246510938
,p_display_sequence=>6
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_ar_students WHERE section_id = :P14_SECTION ORDER BY sort_name'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P14_SECTION'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366663008116476944)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592692172609753367)
,p_plug_name=>'All Attendance Records'
,p_static_id=>'attendance'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'select ATTENDANCE_ID,',
'       SESSION_ID,',
'       STUDENT_ID,',
'       STATUS,',
'       REASON,',
'       MARKED_AT,',
'       MARKED_VIA',
'  from ATTENDANCE'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592692245531753367)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:RP:P15_ATTENDANCE_ID:\#ATTENDANCE_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592692245531753367
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592693578043753373)
,p_db_column_name=>'ATTENDANCE_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Attendance ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261125010104Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592695548896753385)
,p_db_column_name=>'MARKED_AT'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Marked At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592695981671753387)
,p_db_column_name=>'MARKED_VIA'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Marked Via'
,p_column_type=>'STRING'
,p_display_text_as=>'HIDDEN_ESCAPE_SC'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201125205Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(18366659712366476911)
,p_db_column_name=>'REASON'
,p_display_order=>17
,p_column_identifier=>'H'
,p_column_label=>'Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201155220Z')
,p_updated_on=>wwv_flow_imp.dz('20261201155220Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592693938520753376)
,p_db_column_name=>'SESSION_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Session'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592682926728753356)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592694731956753380)
,p_db_column_name=>'STATUS'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Status'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#STATUS#">#STATUS#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104700Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592694322073753378)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Student'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592645334201751735)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592792065547754376)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'ATTENDANCE_ID:SESSION_ID:STUDENT_ID:STATUS:REASON:MARKED_AT'
,p_sort_column_1=>'ATTENDANCE_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18366662486365476938)
,p_plug_name=>'Attendance Register'
,p_static_id=>'attendance-register'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>5
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<div id="ar-app"></div>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201163035Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592697603690753391)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592696370846753389)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592692172609753367)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:15::'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366663132755476945)
,p_name=>'P14_SECTION'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366662486365476938)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201163036Z')
,p_updated_on=>wwv_flow_imp.dz('20261201163036Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592696793546753390)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592692172609753367)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592697197942753390)
,p_event_id=>wwv_flow_imp.id(16592696793546753390)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592692172609753367)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>'Attendance'
,p_alias=>'ATTENDANCE'
,p_page_mode=>'MODAL'
,p_step_title=>'Attendance'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220448Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201155256Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592682198994753355)
,p_plug_name=>'Attendance'
,p_static_id=>'attendance'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'ATTENDANCE'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592688064332753362)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592688420095753362)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592688064332753362)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592688950441753363)
,p_button_id=>wwv_flow_imp.id(16592688420095753362)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592690279279753364)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592688064332753362)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P15_ATTENDANCE_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592689495583753363)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592688064332753362)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P15_ATTENDANCE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592689824282753364)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592688064332753362)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P15_ATTENDANCE_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592682483722753355)
,p_name=>'P15_ATTENDANCE_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Attendance ID'
,p_source=>'ATTENDANCE_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592684796593753359)
,p_name=>'P15_MARKED_AT'
,p_source_data_type=>'TIMESTAMP'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Marked At'
,p_source=>'MARKED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592685553231753360)
,p_name=>'P15_MARKED_VIA'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Marked Via'
,p_source=>'MARKED_VIA'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592684340731753358)
,p_name=>'P15_REASON'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Reason'
,p_placeholder=>'Required when the status is Late'
,p_source=>'REASON'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>200
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261201155256Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592682854063753356)
,p_name=>'P15_SESSION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Session'
,p_source=>'SESSION_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'CLASS_SESSION.SECTION_ID'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592683997597753358)
,p_name=>'P15_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>32
,p_cMaxlength=>10
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592683578263753357)
,p_name=>'P15_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_item_source_plug_id=>wwv_flow_imp.id(16592682198994753355)
,p_prompt=>'Student'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'STUDENT.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(16592685160072753359)
,p_validation_name=>'P15_MARKED_AT must be timestamp'
,p_static_id=>'p15-marked-at-must-be-timestamp'
,p_validation_sequence=>50
,p_validation=>'P15_MARKED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(16592684796593753359)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592691482472753366)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592691482472753366
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592690672379753365)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592682198994753355)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Attendance'
,p_static_id=>'initialize-form-attendance'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592690672379753365
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592691049011753365)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592682198994753355)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Attendance'
,p_static_id=>'process-form-attendance'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592691049011753365
,p_created_on=>wwv_flow_imp.dz('20261123220451Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220451Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00016
begin
wwv_flow_imp_page.create_page(
 p_id=>16
,p_name=>'Leave Applications'
,p_alias=>'LEAVE-APPLICATIONS'
,p_step_title=>'Leave Applications'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129104824Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592717864979754242)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592711550773754213)
,p_plug_name=>'Leave Application'
,p_static_id=>'leave-applications'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'LEAVE_APPLICATION'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104824Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592711647384754213)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'C'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_detail_link=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:RP:P17_APPLICATION_ID:\#APPLICATION_ID#\'
,p_detail_link_text=>'<span role="img" aria-label="Edit" class="fa fa-edit" title="Edit"></span>'
,p_internal_uid=>16592711647384754213
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104824Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592712938208754220)
,p_db_column_name=>'APPLICATION_ID'
,p_display_order=>1
,p_is_primary_key=>'Y'
,p_column_identifier=>'A'
,p_column_label=>'Application ID'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261125010126Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592713770379754225)
,p_db_column_name=>'FROM_DATE'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'From Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592714568460754229)
,p_db_column_name=>'REASON'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Reason'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592716169094754238)
,p_db_column_name=>'REVIEWED_AT'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Reviewed At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592715760798754236)
,p_db_column_name=>'REVIEWED_BY'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Reviewed By'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16591170087868748320)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592714967653754231)
,p_db_column_name=>'STATUS'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Status'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#STATUS#">#STATUS#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104824Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592713356154754223)
,p_db_column_name=>'STUDENT_ID'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Student'
,p_column_type=>'STRING'
,p_display_text_as=>'LOV_ESCAPE_SC'
,p_heading_alignment=>'LEFT'
,p_rpt_named_lov=>wwv_flow_imp.id(16592645334201751735)
,p_rpt_show_filter_lov=>'1'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592715334508754234)
,p_db_column_name=>'SUBMITTED_AT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Submitted At'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592714109349754227)
,p_db_column_name=>'TO_DATE'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'To Date'
,p_column_type=>'DATE'
,p_heading_alignment=>'LEFT'
,p_tz_dependent=>'N'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16592801972241754388)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'APPLICATION_ID:STUDENT_ID:FROM_DATE:TO_DATE:REASON:STATUS:SUBMITTED_AT:REVIEWED_BY:REVIEWED_AT:'
,p_sort_column_1=>'APPLICATION_ID'
,p_sort_direction_1=>'ASC'
,p_created_on=>wwv_flow_imp.dz('20261123220501Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592716582415754240)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592711550773754213)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'RIGHT_OF_IR_SEARCH_BAR'
,p_button_redirect_url=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:17::'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(16592716954770754241)
,p_name=>'Edit Report - Dialog Closed'
,p_static_id=>'edit-report-dialog-closed'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(16592711550773754213)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterclosedialog'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(16592717302649754241)
,p_event_id=>wwv_flow_imp.id(16592716954770754241)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(16592711550773754213)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00017
begin
wwv_flow_imp_page.create_page(
 p_id=>17
,p_name=>'Leave Application'
,p_alias=>'LEAVE-APPLICATION'
,p_page_mode=>'MODAL'
,p_step_title=>'Leave Application'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>1664614232864994871
,p_page_template_options=>'#DEFAULT#:js-dialog-class-t-Drawer--pullOutEnd'
,p_dialog_chained=>'N'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261123220457Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201165437Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592707471744754207)
,p_plug_name=>'Buttons'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2129856781885180476
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_03'
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592700000356754193)
,p_plug_name=>'Leave Application'
,p_static_id=>'leave-application'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4504868307683981366
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'LEAVE_APPLICATION'
,p_include_rowid_column=>false
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592707894889754208)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(16592707471744754207)
,p_button_name=>'CANCEL'
,p_static_id=>'cancel'
,p_show_as_disabled=>false
,p_button_action=>'DEFINED_BY_DA_ACTION'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Cancel'
,p_button_position=>'CLOSE'
,p_warn_on_unsaved_changes=>null
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_component_da_action(
 p_id=>wwv_flow_imp.id(16592708301746754208)
,p_button_id=>wwv_flow_imp.id(16592707894889754208)
,p_action_sequence=>10
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_static_id=>'native-dialog-cancel'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592709641385754210)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16592707471744754207)
,p_button_name=>'CREATE'
,p_static_id=>'create'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Create'
,p_button_position=>'NEXT'
,p_button_condition=>'P17_APPLICATION_ID'
,p_button_condition_type=>'ITEM_IS_NULL'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592708812314754209)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(16592707471744754207)
,p_button_name=>'DELETE'
,p_static_id=>'delete'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#:t-Button--danger:t-Button--simple'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Delete'
,p_button_position=>'DELETE'
,p_button_execute_validations=>'N'
,p_confirm_message=>'&APP_TEXT$DELETE_MSG!RAW.'
,p_confirm_style=>'danger'
,p_button_condition=>'P17_APPLICATION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'DELETE'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16592709202912754210)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(16592707471744754207)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Apply Changes'
,p_button_position=>'NEXT'
,p_button_condition=>'P17_APPLICATION_ID'
,p_button_condition_type=>'ITEM_IS_NOT_NULL'
,p_database_action=>'UPDATE'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592700308577754195)
,p_name=>'P17_APPLICATION_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_is_primary_key=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Application ID'
,p_source=>'APPLICATION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_field_template=>1612549789555753698
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592701106603754196)
,p_name=>'P17_FROM_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'From Date'
,p_source=>'FROM_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592701909921754198)
,p_name=>'P17_REASON'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>50
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Reason'
,p_source=>'REASON'
,p_display_as=>'NATIVE_TEXTAREA'
,p_cSize=>60
,p_cMaxlength=>300
,p_cHeight=>4
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592703909152754202)
,p_name=>'P17_REVIEWED_AT'
,p_source_data_type=>'TIMESTAMP'
,p_item_sequence=>90
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Reviewed At'
,p_source=>'REVIEWED_AT'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592703546087754201)
,p_name=>'P17_REVIEWED_BY'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>80
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Reviewed By'
,p_source=>'REVIEWED_BY'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'FACULTY.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549609962752680
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592702354443754199)
,p_name=>'P17_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>60
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_default=>'Pending'
,p_prompt=>'Status'
,p_source=>'STATUS'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>'STATIC:Pending;Pending,Approved;Approved,Rejected;Rejected'
,p_cHeight=>1
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_inline_help_text=>unistr('Approving a leave turns the student\2019s absences on those dates into Excused (trigger T5).')
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261201165437Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592700757986754195)
,p_name=>'P17_STUDENT_ID'
,p_source_data_type=>'VARCHAR2'
,p_is_required=>true
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Student'
,p_source=>'STUDENT_ID'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_named_lov=>'STUDENT.NAME'
,p_lov_display_null=>'YES'
,p_cHeight=>1
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_lov_display_extra=>'YES'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592702793436754200)
,p_name=>'P17_SUBMITTED_AT'
,p_source_data_type=>'TIMESTAMP'
,p_is_query_only=>true
,p_item_sequence=>70
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'Submitted At'
,p_source=>'SUBMITTED_AT'
,p_display_as=>'NATIVE_DISPLAY_ONLY'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'based_on', 'VALUE',
  'format', 'PLAIN',
  'send_on_page_submit', 'Y',
  'show_line_breaks', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261201165437Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16592701507831754197)
,p_name=>'P17_TO_DATE'
,p_source_data_type=>'DATE'
,p_is_required=>true
,p_item_sequence=>40
,p_item_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_item_source_plug_id=>wwv_flow_imp.id(16592700000356754193)
,p_prompt=>'To Date'
,p_source=>'TO_DATE'
,p_display_as=>'NATIVE_DATE_PICKER_APEX'
,p_cSize=>32
,p_cMaxlength=>255
,p_label_alignment=>'RIGHT'
,p_field_template=>1612549789555753698
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220501Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(16592704322344754203)
,p_validation_name=>'P17_REVIEWED_AT must be timestamp'
,p_static_id=>'p17-reviewed-at-must-be-timestamp'
,p_validation_sequence=>80
,p_validation=>'P17_REVIEWED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(16592703909152754202)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(16592703187567754200)
,p_validation_name=>'P17_SUBMITTED_AT must be timestamp'
,p_static_id=>'p17-submitted-at-must-be-timestamp'
,p_validation_sequence=>60
,p_validation=>'P17_SUBMITTED_AT'
,p_validation_type=>'ITEM_IS_TIMESTAMP'
,p_error_message=>'#LABEL# must be a valid timestamp.'
,p_associated_item=>wwv_flow_imp.id(16592702793436754200)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592710840661754212)
,p_process_sequence=>50
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_CLOSE_WINDOW'
,p_process_name=>'Close Dialog'
,p_static_id=>'close-dialog'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'CREATE,SAVE,DELETE'
,p_process_when_type=>'REQUEST_IN_CONDITION'
,p_internal_uid=>16592710840661754212
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592710087795754211)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_region_id=>wwv_flow_imp.id(16592700000356754193)
,p_process_type=>'NATIVE_FORM_INIT'
,p_process_name=>'Initialize form Leave Application'
,p_static_id=>'initialize-form-leave-application'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'current_row_total_item', '',
  'next_primary_key_items', '',
  'previous_primary_key_items', '')).to_clob
,p_internal_uid=>16592710087795754211
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16592710495450754211)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(16592700000356754193)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Process form Leave Application'
,p_static_id=>'process-form-leave-application'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16592710495450754211
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220459Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00018
begin
wwv_flow_imp_page.create_page(
 p_id=>18
,p_name=>'Exam Eligibility'
,p_alias=>'EXAM-ELIGIBILITY'
,p_step_title=>'Exam Eligibility'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define additiona'
||'l views of the data using the chart, group by, and pivot options.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data. Enter you email address and time frame under subscription to be sent the data on a regular basis.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive report back to the default settings.</p>'))
,p_page_component_map=>'18'
,p_created_on=>wwv_flow_imp.dz('20261123220459Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592725809194754284)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592719838126754247)
,p_plug_name=>'Exam Eligibility'
,p_static_id=>'exam-eligibility'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT student_code,',
'       student_name,',
'       section_label,',
'       faculty_name,',
'       held_sessions,',
'       effective_attended,',
'       attendance_pct,',
'       min_percentage AS required_pct,',
'       computed_status AS status,',
'       exam_eligibility,',
'       attendance_marks',
'FROM   v_attendance_summary',
'ORDER  BY attendance_pct'))
,p_plug_source_type=>'NATIVE_IR'
,p_prn_content_disposition=>'ATTACHMENT'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_ai_enabled=>false
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet(
 p_id=>wwv_flow_imp.id(16592719916683754247)
,p_max_row_count_message=>'The maximum row count for this report is #MAX_ROW_COUNT# rows.  Please apply a filter to reduce the number of records in your query.'
,p_no_data_found_message=>'No data found.'
,p_allow_save_rpt_public=>'Y'
,p_pagination_type=>'ROWS_X_TO_Y'
,p_pagination_display_pos=>'BOTTOM_RIGHT'
,p_report_list_mode=>'TABS'
,p_lazy_loading=>false
,p_show_detail_link=>'N'
,p_show_notify=>'Y'
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>'Y'
,p_internal_uid=>16592719916683754247
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592725144503754282)
,p_db_column_name=>'ATTENDANCE_MARKS'
,p_display_order=>11
,p_column_identifier=>'K'
,p_column_label=>'Attendance Marks'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592723592717754276)
,p_db_column_name=>'ATTENDANCE_PCT'
,p_display_order=>7
,p_column_identifier=>'G'
,p_column_label=>'Attendance Pct'
,p_column_html_expression=>'<div class="ewu-pct" data-s="#STATUS#"><span class="ewu-pct-track"><i style="width:#ATTENDANCE_PCT#%"></i></span><b>#ATTENDANCE_PCT#%</b></div>'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592723123260754275)
,p_db_column_name=>'EFFECTIVE_ATTENDED'
,p_display_order=>6
,p_column_identifier=>'F'
,p_column_label=>'Effective Attended'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592724794022754281)
,p_db_column_name=>'EXAM_ELIGIBILITY'
,p_display_order=>10
,p_column_identifier=>'J'
,p_column_label=>'Exam Eligibility'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#EXAM_ELIGIBILITY#">#EXAM_ELIGIBILITY#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592722306195754272)
,p_db_column_name=>'FACULTY_NAME'
,p_display_order=>4
,p_column_identifier=>'D'
,p_column_label=>'Faculty Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592722710644754273)
,p_db_column_name=>'HELD_SESSIONS'
,p_display_order=>5
,p_column_identifier=>'E'
,p_column_label=>'Held Sessions'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592723934973754278)
,p_db_column_name=>'REQUIRED_PCT'
,p_display_order=>8
,p_column_identifier=>'H'
,p_column_label=>'Required Pct'
,p_column_type=>'NUMBER'
,p_heading_alignment=>'RIGHT'
,p_column_alignment=>'RIGHT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592721945241754270)
,p_db_column_name=>'SECTION_LABEL'
,p_display_order=>3
,p_column_identifier=>'C'
,p_column_label=>'Section Label'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592724337390754279)
,p_db_column_name=>'STATUS'
,p_display_order=>9
,p_column_identifier=>'I'
,p_column_label=>'Status'
,p_column_html_expression=>'<span class="ewu-badge" data-s="#STATUS#">#STATUS#</span>'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261129104640Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592721182620754265)
,p_db_column_name=>'STUDENT_CODE'
,p_display_order=>1
,p_column_identifier=>'A'
,p_column_label=>'Student Code'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_column(
 p_id=>wwv_flow_imp.id(16592721562864754268)
,p_db_column_name=>'STUDENT_NAME'
,p_display_order=>2
,p_column_identifier=>'B'
,p_column_label=>'Student Name'
,p_column_type=>'STRING'
,p_heading_alignment=>'LEFT'
,p_use_as_row_header=>'N'
,p_available_clientside=>'N'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_worksheet_rpt(
 p_id=>wwv_flow_imp.id(16593320377842787198)
,p_application_user=>'APXWS_DEFAULT'
,p_report_seq=>10
,p_report_alias=>'primary'
,p_status=>'PUBLIC'
,p_is_default=>'Y'
,p_report_columns=>'STUDENT_CODE:STUDENT_NAME:SECTION_LABEL:FACULTY_NAME:HELD_SESSIONS:EFFECTIVE_ATTENDED:ATTENDANCE_PCT:REQUIRED_PCT:STATUS:EXAM_ELIGIBILITY:ATTENDANCE_MARKS'
,p_created_on=>wwv_flow_imp.dz('20261123221029Z')
,p_updated_on=>wwv_flow_imp.dz('20261123221029Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00019
begin
wwv_flow_imp_page.create_page(
 p_id=>19
,p_name=>'Dashboard'
,p_alias=>'DASHBOARD'
,p_step_title=>'Dashboard'
,p_autocomplete_on_off=>'OFF'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'',
'.ewu-kpi-host .t-Report-cell, .ewu-kpi-host .t-Report-report { padding:0; border:0; background:none; }',
'.ewu-kpi-host .t-Report-report { width:100%; }',
'.ewu-kpi-host table, .ewu-kpi-host .t-Report-wrap, .ewu-kpi-host .t-Report-tableWrap { width:100%; }',
'.ewu-kpi-host .t-Report-cell { display:block; }',
''))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201162402Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592733381462754303)
,p_plug_name=>'Absences per Section'
,p_static_id=>'absences-per-section'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>40
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16592733716600754304)
,p_region_id=>wwv_flow_imp.id(16592733381462754303)
,p_chart_type=>'bar'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16592735425662754305)
,p_chart_id=>wwv_flow_imp.id(16592733716600754304)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'TABLE'
,p_max_row_count=>20
,p_query_table=>'V_ATTENDANCE_SUMMARY'
,p_include_rowid_column=>false
,p_series_type=>'bar'
,p_items_value_column_name=>'ABSENT_COUNT'
,p_items_label_column_name=>'SECTION_LABEL'
,p_aggregate_function=>'SUM'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16592734209259754304)
,p_chart_id=>wwv_flow_imp.id(16592733716600754304)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16592734847171754304)
,p_chart_id=>wwv_flow_imp.id(16592733716600754304)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592729127042754299)
,p_plug_name=>'Attendance Status'
,p_static_id=>'attendance-status'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16592729579686754300)
,p_region_id=>wwv_flow_imp.id(16592729127042754299)
,p_chart_type=>'pie'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16592730098337754300)
,p_chart_id=>wwv_flow_imp.id(16592729579686754300)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'TABLE'
,p_max_row_count=>20
,p_query_table=>'V_ATTENDANCE_SUMMARY'
,p_include_rowid_column=>false
,p_series_type=>'pie'
,p_items_label_column_name=>'COMPUTED_STATUS'
,p_aggregate_function=>'COUNT'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592736063949754305)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592727659813754288)
,p_plug_name=>'Exam Eligibility'
,p_static_id=>'exam-eligibility'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16592728027702754289)
,p_region_id=>wwv_flow_imp.id(16592727659813754288)
,p_chart_type=>'pie'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_value_format_type=>'decimal'
,p_value_decimal_places=>0
,p_value_format_scaling=>'auto'
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_pie_other_threshold=>0
,p_pie_selection_effect=>'highlight'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16592728591825754289)
,p_chart_id=>wwv_flow_imp.id(16592728027702754289)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'TABLE'
,p_max_row_count=>20
,p_query_table=>'V_ATTENDANCE_SUMMARY'
,p_include_rowid_column=>false
,p_series_type=>'pie'
,p_items_label_column_name=>'EXAM_ELIGIBILITY'
,p_aggregate_function=>'COUNT'
,p_items_label_rendered=>true
,p_items_label_position=>'auto'
,p_items_label_display_as=>'LABEL'
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366658861792476902)
,p_name=>'Overview'
,p_static_id=>'overview'
,p_template=>3374665444246510938
,p_display_sequence=>5
,p_region_css_classes=>' ewu-kpi-host'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT ''<div class="ewu-kpis">''',
'    || ''<div class="ewu-kpi ewu-kpi--navy"><span class="fa fa-users"></span><div><b>''',
'    || (SELECT COUNT(*) FROM student) || ''</b><small>Total Students</small></div></div>''',
'    || ''<div class="ewu-kpi ewu-kpi--blue"><span class="fa fa-calendar-check-o"></span><div><b>''',
'    || (SELECT COUNT(*) FROM class_session WHERE status IN (''Held'', ''Makeup'')) || ''</b><small>Classes Held</small></div></div>''',
'    || ''<div class="ewu-kpi ewu-kpi--green"><span class="fa fa-percent"></span><div><b>''',
'    || TO_CHAR((SELECT ROUND(AVG(attendance_pct), 1) FROM v_attendance_summary), ''FM990.0'') || ''%</b><small>Average Attendance</small></div></div>''',
'    || ''<div class="ewu-kpi ewu-kpi--red"><span class="fa fa-ban"></span><div><b>''',
'    || (SELECT COUNT(*) FROM v_attendance_summary WHERE exam_eligibility = ''Not Eligible'') || ''</b><small>Not Eligible</small></div></div>''',
'    || ''</div>'' AS kpi_html',
'FROM dual'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_headings_type=>'NO_HEADINGS'
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261129104947Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161243Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366662074235476934)
,p_query_column_id=>1
,p_column_alias=>'KPI_HTML'
,p_column_display_sequence=>10
,p_heading_alignment=>'LEFT'
,p_disable_sort_column=>'N'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201161243Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16592730662838754301)
,p_plug_name=>'Students per Section'
,p_static_id=>'students-per-section'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_JET_CHART'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart(
 p_id=>wwv_flow_imp.id(16592731009969754301)
,p_region_id=>wwv_flow_imp.id(16592730662838754301)
,p_chart_type=>'bar'
,p_lazy_loading=>false
,p_animation_on_display=>'auto'
,p_animation_on_data_change=>'auto'
,p_orientation=>'vertical'
,p_data_cursor=>'auto'
,p_data_cursor_behavior=>'auto'
,p_hover_behavior=>'dim'
,p_stack=>'off'
,p_stack_label=>'off'
,p_connect_nulls=>'Y'
,p_sorting=>'label-asc'
,p_fill_multi_series_gaps=>true
,p_tooltip_rendered=>'Y'
,p_show_series_name=>true
,p_show_group_name=>true
,p_show_value=>true
,p_legend_rendered=>'off'
,p_overview_rendered=>'off'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_series(
 p_id=>wwv_flow_imp.id(16592732711426754303)
,p_chart_id=>wwv_flow_imp.id(16592731009969754301)
,p_static_id=>'series-1'
,p_seq=>10
,p_name=>'Series 1'
,p_data_source_type=>'TABLE'
,p_max_row_count=>20
,p_query_table=>'V_ATTENDANCE_SUMMARY'
,p_include_rowid_column=>false
,p_series_type=>'bar'
,p_items_label_column_name=>'SECTION_LABEL'
,p_aggregate_function=>'COUNT'
,p_items_label_rendered=>false
,p_threshold_display=>'onIndicator'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16592731564100754302)
,p_chart_id=>wwv_flow_imp.id(16592731009969754301)
,p_static_id=>'x'
,p_axis=>'x'
,p_is_rendered=>'on'
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_tick_label_rotation=>'auto'
,p_tick_label_position=>'outside'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_jet_chart_axis(
 p_id=>wwv_flow_imp.id(16592732181817754302)
,p_chart_id=>wwv_flow_imp.id(16592731009969754301)
,p_static_id=>'y'
,p_axis=>'y'
,p_is_rendered=>'on'
,p_format_type=>'decimal'
,p_decimal_places=>0
,p_format_scaling=>'auto'
,p_scaling=>'linear'
,p_baseline_scaling=>'zero'
,p_position=>'auto'
,p_major_tick_rendered=>'auto'
,p_minor_tick_rendered=>'auto'
,p_tick_label_rendered=>'on'
,p_created_on=>wwv_flow_imp.dz('20261123220500Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220500Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_00020
begin
wwv_flow_imp_page.create_page(
 p_id=>20
,p_name=>'Take Attendance'
,p_alias=>'TAKE-ATTENDANCE'
,p_step_title=>'Take Attendance'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'var RC = (function () {',
'    ''use strict'';',
'    var MARKS = [''Present'', ''Late'', ''Absent''];',
'    var KEYS = { p: ''Present'', l: ''Late'', a: ''Absent'' };',
'    var S = { sections: [], sectionId: null, sessions: [], session: null, policy: null,',
'              students: [], filter: '''', roll: 0, busy: false };',
'    var esc = function (v) { return apex.util.escapeHTML(v == null ? '''' : String(v)); };',
'    var root;',
'',
'    /* Data comes from three hidden SQL report regions (views V_RC_SECTIONS, V_RC_SESSIONS, V_RC_ROSTER).',
'       Each row holds one JSON object in column J. No PL/SQL callbacks. */',
'    function rows(staticId) {',
'        var el = document.getElementById(staticId);',
'        if (!el) { return []; }',
'        return Array.prototype.map.call(el.querySelectorAll(''td[headers="J"]''), function (td) {',
'            try { return JSON.parse(td.textContent); } catch (e) { return null; }',
'        }).filter(Boolean);',
'    }',
'    function refreshData(staticId, item, value) {',
'        apex.item(item).setValue(value);',
'        return new Promise(function (resolve) {',
'            apex.jQuery(''#'' + staticId).one(''apexafterrefresh'', function () { resolve(rows(staticId)); });',
'            apex.region(staticId).refresh();',
'        });',
'    }',
'    /* Writes go through a native Form DML process on view V_RC_COMMAND (INSTEAD OF trigger). */',
'    function command(cmd, values) {',
'        apex.item(''P20_CMD'').setValue(cmd);',
'        Object.keys(values).forEach(function (k) { apex.item(k).setValue(values[k]); });',
'        apex.page.submit({ request: cmd, showWait: true });',
'    }',
'    function initials(n) {',
'        var p = String(n).replace(/^(Md\.?|Dr\.?)\s+/i, '''').trim().split(/\s+/);',
'        return ((p[0] || ''?'')[0] + (p.length > 1 ? p[p.length - 1][0] : '''')).toUpperCase();',
'    }',
'    function changes() {',
'        return S.students.filter(function (s) { return s.status && (s.status !== s.saved || (s.status === ''Late'' && (s.reason || '''').trim() !== (s.savedReason || ''''))); });',
'    }',
'    function lateMissing() {',
'        return S.students.filter(function (s) { return s.status === ''Late'' && !(s.reason || '''').trim(); }).length;',
'    }',
'    function unmarked() {',
'        return S.students.filter(function (s) { return !s.status; }).length;',
'    }',
'    /* attendance % = (Present + Late + Excused - one Late per "lates per absence") / classes held.',
'       before(s): without today''s class.  projected(s): with today''s mark (unmarked -> same as before). */',
'    function calc(s, withMark) {',
'        var c = { Present: s.p, Late: s.l, Absent: s.a, Excused: s.e };',
'        var held = s.held;',
'        if (S.session.status !== ''Cancelled'' && s.db) { c[s.db] -= 1; held -= 1; }',
'        if (withMark && S.session.status !== ''Cancelled'' && s.status) { c[s.status] += 1; held += 1; }',
'        if (held <= 0) { return 100; }',
'        var eff = c.Present + c.Excused + c.Late - Math.floor(c.Late / S.policy.lpa);',
'        return Math.round(eff / held * 10000) / 100;',
'    }',
'    function before(s) { return calc(s, false); }',
'    function projected(s) { return calc(s, true); }',
'    function band(p) {',
'        return p < S.policy.min ? ''bad'' : (p < S.policy.warn ? ''warn'' : ''good'');',
'    }',
'    function locked() {',
'        return !S.session || S.session.today !== ''Y'';',
'    }',
'',
'    /* ---------------- render: sections ---------------- */',
'    function renderSections() {',
'        var h = S.sections.map(function (x) {',
'            return ''<button type="button" class="rc-sec'' + (x.id === S.sectionId ? '' is-on'' : '''') + ''" data-sec="'' + esc(x.id) + ''">'' +',
'                ''<span class="rc-sec-code">'' + esc(x.course) + ''<small>Sec '' + esc(x.sec) + ''</small></span>'' +',
'                ''<span class="rc-sec-name">'' + esc(x.name) + ''</span>'' +',
'                ''<span class="rc-sec-fac">'' + esc(x.faculty) + ''</span>'' +',
unistr('                ''<span class="rc-sec-stats"><b>'' + esc(x.enrolled) + ''</b> students \00B7 <b>'' + esc(x.avg) + ''%</b> avg'' +'),
unistr('                (x.risk ? '' \00B7 <em>'' + esc(x.risk) + '' at risk</em>'' : '''') + ''</span></button>'';'),
'        }).join('''');',
'        root.querySelector(''.rc-sections'').innerHTML = h;',
'    }',
'',
'    /* ---------------- render: class timeline ---------------- */',
'    function todayClass() {',
'        return S.sessions.find(function (x) { return x.today === ''Y'' && x.status !== ''Cancelled''; });',
'    }',
'    function renderSessions() {',
'        var box = root.querySelector(''.rc-timeline'');',
'        if (!S.sectionId) { box.innerHTML = ''<p class="rc-hint">Choose a section above to start today\''s class.</p>''; return; }',
'        var dateTxt = new Date().toLocaleDateString(''en-GB'', { weekday: ''long'', day: ''numeric'', month: ''long'', year: ''numeric'' });',
'        var t = todayClass();',
'        var html;',
'        if (t) {',
'            html = ''<div class="rc-start rc-start--open"><span class="rc-start-title"><span class="fa fa-check-circle"></span> Today\''s class is open</span>'' +',
'                ''<span class="rc-start-date"><span class="fa fa-calendar"></span> '' + esc(dateTxt) + '' \u00b7 Class #'' + esc(t.no) + '' \u00b7 '' + esc(t.type) + ''</span>'' +',
'                (S.session && S.session.id === t.id ? '''' : ''<button type="button" class="rc-btn rc-btn--gold" data-act="open-today">Continue marking</button>'') + ''</div>'';',
'        } else {',
'            html = ''<div class="rc-start"><span class="rc-start-title"><span class="fa fa-plus-circle"></span> Start today\''s class</span>'' +',
'                ''<span class="rc-start-date"><span class="fa fa-calendar"></span> '' + esc(dateTxt) + ''</span>'' +',
'                ''<select class="rc-start-type" aria-label="Class type"><option>Lecture</option><option>Lab</option></select>'' +',
'                ''<input class="rc-start-topic" type="text" maxlength="200" placeholder="Topic (optional)" aria-label="Topic">'' +',
'                ''<button type="button" class="rc-btn rc-btn--gold" data-act="start">Start class</button></div>'';',
'        }',
'        box.innerHTML = html + ''<p class="rc-lockline"><span class="fa fa-lock"></span> Attendance can only be taken for today\''s class. Previous classes are locked and cannot be edited.</p>'';',
'    }',
'',
'    /* ---------------- render: board ---------------- */',
'    function tile(s) {',
'        var p = projected(s);',
'        var moved = !!s.status;',
'        var edited = s.status !== s.saved || (s.status === ''Late'' && (s.reason || '''').trim() !== (s.savedReason || ''''));',
'        var b = band(p);',
'        var note = '''';',
'        if (b === ''bad'') { note = ''<span class="rc-flag rc-flag--bad"><span class="fa fa-exclamation-triangle"></span> Not eligible</span>''; }',
'        else if (b === ''warn'') { note = ''<span class="rc-flag rc-flag--warn">Warning</span>''; }',
'        var pctTxt = moved ? esc(before(s).toFixed(1)) + ''% <span class="fa fa-long-arrow-right"></span> <b>'' + p.toFixed(1) + ''%</b>''',
'                           : ''<b>'' + p.toFixed(1) + ''%</b>'';',
'        var btns = MARKS.map(function (k) {',
'            return ''<button type="button" class="rc-mk rc-mk--'' + k + (s.status === k ? '' is-on'' : '''') + ''" data-row-mark="'' + k + ''"'' +',
'                (locked() ? '' disabled'' : '''') + '' aria-pressed="'' + (s.status === k) + ''">'' + k + ''</button>'';',
'        }).join('''');',
'        var extra = s.status === ''Excused'' ? ''<span class="rc-exc">Excused (approved leave)</span>''',
'                  : (!s.status ? ''<span class="rc-exc rc-exc--none">Not marked</span>'' : '''');',
'        var why = s.status === ''Late''',
'            ? ''<span class="rc-reason"><span class="fa fa-pencil" aria-hidden="true"></span><input type="text" class="rc-reason-in" maxlength="200" '' +',
'              ''placeholder="Reason for being late (required)" aria-label="Reason for being late" value="'' + esc(s.reason) + ''"'' +',
'              (locked() ? '' disabled'' : '''') + (!(s.reason || '''').trim() ? '' data-empty="Y"'' : '''') + ''></span>''',
'            : '''';',
'        return ''<div class="rc-row" tabindex="0" data-sid="'' + esc(s.sid) + ''" data-st="'' + esc(s.status || ''None'') + ''"'' +',
'            (edited ? '' data-moved="Y"'' : '''') + ''>'' +',
'            ''<span class="rc-av">'' + esc(initials(s.name)) + ''</span>'' +',
'            ''<span class="rc-who"><span class="rc-nm">'' + esc(s.name) + ''</span><span class="rc-id">'' + esc(s.sid) + ''</span>'' + extra + ''</span>'' +',
'            ''<span class="rc-rowpct"><span class="rc-meter rc-meter--'' + b + ''"><i style="width:'' + Math.max(0, Math.min(100, p)) + ''%"></i>'' +',
'            ''<em style="left:'' + S.policy.min + ''%"></em></span><span class="rc-pct">'' + pctTxt + note + ''</span></span>'' +',
'            ''<span class="rc-mks">'' + btns + ''</span>'' + why + ''</div>'';',
'    }',
'    function renderBoard() {',
'        var box = root.querySelector(''.rc-board'');',
'        if (!S.session) {',
'            box.innerHTML = ''<div class="rc-empty"><span class="fa fa-hand-pointer-o"></span>'' +',
'                ''<p>Start today\''s class to begin taking attendance.</p></div>'';',
'            renderDock(); return;',
'        }',
'        var ses = S.session;',
unistr('        var head = ''<div class="rc-head"><div><div class="rc-kicker">'' + esc(ses.label) + '' \00B7 Class #'' + esc(ses.no) + '' \00B7 '' + esc(ses.type) + ''</div>'' +'),
'            ''<h2 class="rc-title">'' + esc(ses.date) + ''</h2>'' +',
'            (ses.topic ? ''<div class="rc-topic">'' + esc(ses.topic) + ''</div>'' : '''') + ''</div>'' +',
'            ''<div class="rc-tools"><input type="search" class="rc-search" placeholder="Find a student" value="'' + esc(S.filter) + ''">'' +',
'            ''<button type="button" class="rc-btn" data-act="all"'' + (locked() ? '' disabled'' : '''') + ''><span class="fa fa-check-circle"></span> Mark all present</button>'' +',
'            ''<button type="button" class="rc-btn rc-btn--navy" data-act="roll"'' + (locked() ? '' disabled'' : '''') + ''><span class="fa fa-bullhorn"></span> Roll call mode</button></div></div>'';',
'        var banner = '''';',
'        if (ses.today !== ''Y'') { banner = ''<div class="rc-banner rc-banner--lock"><span class="fa fa-lock"></span> This is not today\''s class, so it is locked.</div>''; }',
'        else if (ses.status === ''Cancelled'') { banner = ''<div class="rc-banner">This class was cancelled, so it does not count towards attendance.</div>''; }',
'        var q = S.filter.toLowerCase();',
'        var list = S.students.filter(function (s) { return !q || s.name.toLowerCase().indexOf(q) > -1 || s.sid.indexOf(q) > -1; });',
'        var legend = ''<div class="rc-legend">Choose <b>Present</b>, <b>Late</b> or <b>Absent</b> for every student. A <b>Late</b> mark needs a reason. <b>Save</b> unlocks once all students are marked. '' +',
'            ''Keyboard: select a row and press <kbd>P</kbd> <kbd>L</kbd> <kbd>A</kbd>. '' +',
'            ''The bar shows the student\''s attendance after this mark; the line marks the '' + esc(S.policy.min) + ''% exam limit.</div>'';',
'        box.innerHTML = head + banner + legend + ''<div class="rc-list">'' + (list.length ? list.map(tile).join('''') : ''<p class="rc-hint">No student matches the search.</p>'') + ''</div>'';',
'        renderDock();',
'    }',
'    function refreshTile(sid) {',
'        var s = S.students.find(function (x) { return x.sid === sid; });',
'        var el = root.querySelector(''.rc-row[data-sid="'' + CSS.escape(sid) + ''"]'');',
'        if (s && el) { el.outerHTML = tile(s); }',
'        renderDock();',
'    }',
'',
'    /* ---------------- render: dock ---------------- */',
'    function renderDock() {',
'        var dock = root.querySelector(''.rc-dock'');',
'        if (!S.session) { dock.hidden = true; return; }',
'        dock.hidden = false;',
'        var n = S.students.length || 1;',
'        var cnt = { Present: 0, Late: 0, Absent: 0, Excused: 0, None: 0 };',
'        var risk = 0;',
'        S.students.forEach(function (s) { cnt[s.status || ''None''] += 1; if (projected(s) < S.policy.min) { risk += 1; } });',
'        var seg = [''Present'', ''Late'', ''Absent'', ''Excused'', ''None''].map(function (k) {',
'            return cnt[k] ? ''<i class="rc-seg rc-seg--'' + k + ''" style="flex:'' + cnt[k] + ''"></i>'' : '''';',
'        }).join('''');',
'        var ch = changes().length;',
'        var left = unmarked();',
'        var miss = lateMissing();',
'        var canSave = !left && !miss && ch && !locked();',
'        var hint = left ? ''Mark '' + left + '' more student'' + (left > 1 ? ''s'' : '''') + '' to save''',
'                 : miss ? ''Write a reason for '' + miss + '' late student'' + (miss > 1 ? ''s'' : '''')',
'                 : (ch ? ch + '' unsaved change'' + (ch > 1 ? ''s'' : '''') : ''All changes saved'');',
'        dock.innerHTML = ''<div class="rc-dock-bar">'' + seg + ''</div>'' +',
'            ''<div class="rc-dock-row"><div class="rc-counts">'' +',
'            ''<span><i class="rc-dot rc-dot--Present"></i>'' + cnt.Present + '' present</span>'' +',
'            ''<span><i class="rc-dot rc-dot--Late"></i>'' + cnt.Late + '' late</span>'' +',
'            ''<span><i class="rc-dot rc-dot--Absent"></i>'' + cnt.Absent + '' absent</span>'' +',
'            ''<span><i class="rc-dot rc-dot--Excused"></i>'' + cnt.Excused + '' excused</span>'' +',
'            (cnt.None ? ''<span><i class="rc-dot rc-dot--None"></i>'' + cnt.None + '' not marked</span>'' : '''') +',
'            ''<span class="rc-risk">'' + risk + '' of '' + S.students.length + '' below '' + esc(S.policy.min) + ''%</span></div>'' +',
'            ''<div class="rc-save"><span class="rc-pending">'' + hint + ''</span>'' +',
'            ''<button type="button" class="rc-btn rc-btn--gold" data-act="save"'' + (canSave ? '''' : '' disabled'') + ''>'' +',
'            ''<span class="fa fa-save"></span> Save attendance</button></div></div>'';',
'    }',
'',
'    /* ---------------- roll call mode ---------------- */',
'    function renderRoll() {',
'        var ov = root.querySelector(''.rc-roll'');',
'        var s = S.students[S.roll];',
'        if (!s) {',
'            ov.innerHTML = ''<div class="rc-roll-card rc-roll-done"><span class="fa fa-check-circle"></span>'' +',
'                ''<h3>Roll call complete</h3><p>'' + (unmarked() ? unmarked() + '' student(s) still not marked.'' : changes().length + '' mark(s) ready to save.'') + ''</p>'' +',
'                ''<div class="rc-roll-actions"><button type="button" class="rc-btn rc-btn--gold" data-act="roll-save">Save now</button>'' +',
'                ''<button type="button" class="rc-btn" data-act="roll-close">Back to board</button></div></div>'';',
'            return;',
'        }',
'        var p = projected(s);',
unistr('        ov.innerHTML = ''<div class="rc-roll-top"><span>'' + esc(S.session.label) + '' \00B7 Class #'' + esc(S.session.no) + ''</span>'' +'),
'            ''<span>'' + (S.roll + 1) + '' / '' + S.students.length + ''</span>'' +',
'            ''<button type="button" class="rc-roll-x" data-act="roll-close" aria-label="Close">&times;</button></div>'' +',
'            ''<div class="rc-roll-progress"><i style="width:'' + ((S.roll) / S.students.length * 100) + ''%"></i></div>'' +',
'            ''<div class="rc-roll-card" data-st="'' + esc(s.status || ''None'') + ''">'' +',
'            ''<span class="rc-roll-av">'' + esc(initials(s.name)) + ''</span>'' +',
'            ''<h3>'' + esc(s.name) + ''</h3><div class="rc-roll-id">'' + esc(s.sid) + ''</div>'' +',
'            ''<div class="rc-roll-pct rc-roll-pct--'' + band(p) + ''">Attendance after this mark: <b>'' + p.toFixed(1) + ''%</b>'' +',
unistr('            (band(p) === ''bad'' ? '' \2014 below the '' + esc(S.policy.min) + ''% exam limit'' : '''') + ''</div>'' +'),
'            ''<div class="rc-roll-btns">'' + MARKS.map(function (k) {',
'                return ''<button type="button" class="rc-roll-btn rc-roll-btn--'' + k + (s.status === k ? '' is-on'' : '''') +',
'                    ''" data-mark="'' + k + ''"><kbd>'' + k[0] + ''</kbd>'' + k + ''</button>'';',
'            }).join('''') + ''</div>'' +',
'            (s.status === ''Late'' ? ''<div class="rc-roll-reason"><input type="text" class="rc-reason-in rc-roll-reason-in" maxlength="200" '' +',
'                ''placeholder="Reason for being late (required), then press Enter" aria-label="Reason for being late" value="'' + esc(s.reason) + ''"></div>'' : '''') +',
'            ''<div class="rc-roll-nav"><button type="button" class="rc-btn" data-act="roll-prev">&larr; Previous</button>'' +',
unistr('            ''<span>Keys: P L A \00B7 arrows to move \00B7 Esc to close</span>'' +'),
'            ''<button type="button" class="rc-btn" data-act="roll-next">Next &rarr;</button></div></div>'';',
'    }',
'    function openRoll() {',
'        S.roll = 0;',
'        var ov = root.querySelector(''.rc-roll'');',
'        ov.hidden = false;',
'        document.body.classList.add(''rc-noscroll'');',
'        renderRoll();',
'    }',
'    function closeRoll() {',
'        root.querySelector(''.rc-roll'').hidden = true;',
'        document.body.classList.remove(''rc-noscroll'');',
'        renderBoard();',
'    }',
'    function rollMark(k) {',
'        var s = S.students[S.roll];',
'        if (!s) { return; }',
'        s.status = k;',
'        if (k === ''Late'') {',
'            renderRoll();',
'            var ri = root.querySelector(''.rc-roll-reason-in'');',
'            if (ri) { ri.focus(); }',
'            return;',
'        }',
'        S.roll += 1;',
'        renderRoll();',
'    }',
'',
'    /* ---------------- data loading ---------------- */',
'    function loadSections() {',
'        S.sections = rows(''rc_data_sections'');',
'        renderSections();',
'        var keep = apex.item(''P20_SEL_SECTION'').getValue();',
'        if (keep && S.sections.some(function (x) { return x.id === keep; })) {',
'            S.sectionId = keep;',
'            renderSections();',
'            return loadSessions();',
'        }',
'        return Promise.resolve();',
'    }',
'    function loadSessions() {',
'        return refreshData(''rc_data_sessions'', ''P20_SEL_SECTION'', S.sectionId).then(function (d) {',
'            S.sessions = d || [];',
'            renderSessions();',
'            var t = todayClass();',
'            if (t && (!S.session || S.session.id !== t.id)) { return loadRoster(t.id); }',
'        });',
'    }',
'    function loadRoster(id) {',
'        return refreshData(''rc_data_roster'', ''P20_SEL_SESSION'', id).then(function (d) {',
'            var head = d.filter(function (x) { return x.k === ''H''; })[0];',
'            if (!head) { apex.message.showErrors([{ type: ''error'', location: ''page'', message: ''Could not load class'', unsafe: false }]); return; }',
'            S.session = head.session;',
'            S.policy = head.policy;',
'            S.students = d.filter(function (x) { return x.k === ''S''; }).map(function (s) {',
'                s.db = s.status;',
'                if (s.auto === ''Y'') { s.status = null; }',
'                s.saved = s.status;',
'                s.reason = s.reason || '''';',
'                s.savedReason = s.reason;',
'                return s;',
'            });',
'            renderSessions();',
'            renderBoard();',
'        });',
'    }',
'    function guard(next) {',
'        if (changes().length) {',
'            apex.message.confirm(''You have unsaved attendance changes. Discard them?'', function (ok) { if (ok) { next(); } });',
'        } else { next(); }',
'    }',
'',
'    /* ---------------- actions ---------------- */',
'    function save() {',
'        var list = changes().map(function (s) { return { sid: s.sid, st: s.status, rs: s.status === ''Late'' ? (s.reason || '''').trim() : null }; });',
'        if (!list.length || S.busy || unmarked() || lateMissing()) { return; }',
'        S.busy = true;',
'        command(''SAVE'', { P20_SESSION_ID: S.session.id, P20_MARKS: JSON.stringify(list) });',
'    }',
'    function startClass() {',
'        var type = root.querySelector(''.rc-start-type'').value;',
'        var topic = root.querySelector(''.rc-start-topic'').value;',
'        command(''START'', { P20_SECTION_ID: S.sectionId, P20_SESSION_TYPE: type, P20_TOPIC: topic });',
'    }',
'    function setMark(sid, k) {',
'        var s = S.students.find(function (x) { return x.sid === sid; });',
'        if (!s || locked()) { return; }',
'        s.status = k;',
'        refreshTile(sid);',
'        var el = root.querySelector(''.rc-row[data-sid="'' + CSS.escape(sid) + ''"]'');',
'        if (el) { var fi = k === ''Late'' ? el.querySelector(''.rc-reason-in'') : null; (fi || el).focus(); }',
'    }',
'',
'    /* ---------------- events ---------------- */',
'    function bind() {',
'        root.addEventListener(''click'', function (e) {',
'            var t = e.target.closest(''[data-sec],[data-ses],[data-act],[data-row-mark],[data-mark]'');',
'            if (!t) { return; }',
'            if (t.dataset.sec) {',
'                guard(function () { S.sectionId = t.dataset.sec; S.session = null; S.students = []; renderSections(); renderBoard(); loadSessions(); });',
'            } else if (t.dataset.ses) {',
'                guard(function () { loadRoster(t.dataset.ses); });',
'            } else if (t.dataset.mark) {',
'                rollMark(t.dataset.mark);',
'            } else if (t.dataset.rowMark) {',
'                setMark(t.closest(''.rc-row'').dataset.sid, t.dataset.rowMark);',
'            } else {',
'                switch (t.dataset.act) {',
'                    case ''start'': startClass(); break;',
'                    case ''open-today'': if (todayClass()) { loadRoster(todayClass().id); } break;',
'                    case ''all'': S.students.forEach(function (s) { s.status = ''Present''; }); renderBoard(); break;',
'                    case ''roll'': openRoll(); break;',
'                    case ''roll-close'': closeRoll(); break;',
'                    case ''roll-prev'': S.roll = Math.max(0, S.roll - 1); renderRoll(); break;',
'                    case ''roll-next'': S.roll = Math.min(S.students.length, S.roll + 1); renderRoll(); break;',
'                    case ''roll-save'': closeRoll(); save(); break;',
'                    case ''save'': save(); break;',
'                }',
'            }',
'        });',
'        root.addEventListener(''input'', function (e) {',
'            if (e.target.classList.contains(''rc-reason-in'')) {',
'                var row = e.target.closest(''.rc-row'');',
'                var cur = row ? S.students.find(function (x) { return x.sid === row.dataset.sid; }) : S.students[S.roll];',
'                if (cur) { cur.reason = e.target.value; }',
'                if (e.target.value.trim()) { e.target.removeAttribute(''data-empty''); } else { e.target.setAttribute(''data-empty'', ''Y''); }',
'                if (row) { row.setAttribute(''data-moved'', ''Y''); }',
'                renderDock();',
'                return;',
'            }',
'            if (e.target.classList.contains(''rc-search'')) {',
'                S.filter = e.target.value;',
'                var pos = e.target.selectionStart;',
'                renderBoard();',
'                var inp = root.querySelector(''.rc-search'');',
'                inp.focus();',
'                inp.setSelectionRange(pos, pos);',
'            }',
'        });',
'        document.addEventListener(''keydown'', function (e) {',
'            var roll = root.querySelector(''.rc-roll'');',
'            if (e.target.classList && e.target.classList.contains(''rc-reason-in'')) {',
'                if (e.key === ''Enter'') {',
'                    e.preventDefault();',
'                    if (!roll.hidden) { if (e.target.value.trim()) { S.roll += 1; renderRoll(); } }',
'                    else { var r0 = e.target.closest(''.rc-row''); if (r0) { r0.focus(); } }',
'                } else if (e.key === ''Escape'' && !roll.hidden) { closeRoll(); }',
'                return;',
'            }',
'            if (!roll.hidden) {',
'                var k = KEYS[e.key.toLowerCase()];',
'                if (k) { e.preventDefault(); rollMark(k); }',
'                else if (e.key === ''ArrowRight'') { S.roll = Math.min(S.students.length, S.roll + 1); renderRoll(); }',
'                else if (e.key === ''ArrowLeft'') { S.roll = Math.max(0, S.roll - 1); renderRoll(); }',
'                else if (e.key === ''Escape'') { closeRoll(); }',
'                return;',
'            }',
'            var tile = document.activeElement && document.activeElement.closest && document.activeElement.closest(''.rc-row'');',
'            if (tile && KEYS[e.key.toLowerCase()]) { e.preventDefault(); setMark(tile.dataset.sid, KEYS[e.key.toLowerCase()]); }',
'        });',
'    }',
'',
'    function init() {',
'        root = document.getElementById(''rc-app'');',
'        if (!root) { return; }',
'        root.innerHTML =',
'            ''<div class="rc-step"><span class="rc-step-no">1</span> Choose a section</div>'' +',
'            ''<div class="rc-sections"></div>'' +',
'            ''<div class="rc-step"><span class="rc-step-no">2</span> Start today\''s class</div>'' +',
'            ''<div class="rc-timeline"></div>'' +',
'            ''<div class="rc-step"><span class="rc-step-no">3</span> Mark the class</div>'' +',
'            ''<div class="rc-board"></div>'' +',
'            ''<div class="rc-dock" hidden></div>'' +',
'            ''<div class="rc-roll" hidden></div>'';',
'        bind();',
'        renderSessions();',
'        renderBoard();',
'        loadSections();',
'    }',
'    return { init: init };',
'})();',
''))
,p_javascript_code_onload=>'RC.init();'
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#rc-app { --navy:#1F3A5F; --navy2:#2B4C7E; --gold:#C9A227; --ink:#1D2939; --mute:#667085; --line:#E4E7EC;',
'  --P:#2E9E5B; --L:#E0A100; --A:#D92D20; --E:#2563EB; --N:#98A2B3; padding-bottom:120px; color:var(--ink); }',
'.rc-step { display:flex; align-items:center; gap:10px; margin:18px 0 10px; font-size:13px; font-weight:700;',
'  letter-spacing:.06em; text-transform:uppercase; color:var(--navy); }',
'.rc-step-no { width:24px; height:24px; border-radius:50%; background:var(--navy); color:#fff; display:grid; place-items:center; font-size:12px; }',
'.rc-hint { color:var(--mute); margin:6px 0; }',
'',
'/* sections */',
'.rc-sections { display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:12px; }',
'.rc-sec { text-align:left; background:#fff; border:1px solid var(--line); border-radius:14px; padding:14px 16px; cursor:pointer;',
'  display:flex; flex-direction:column; gap:4px; transition:transform .12s, box-shadow .12s, border-color .12s; }',
'.rc-sec:hover { transform:translateY(-2px); box-shadow:0 8px 20px rgba(16,24,40,.08); }',
'.rc-sec.is-on { border-color:var(--navy); box-shadow:0 0 0 3px rgba(31,58,95,.15); background:linear-gradient(180deg,#F4F7FB,#fff); }',
'.rc-sec-code { font-size:22px; font-weight:800; color:var(--navy); letter-spacing:-.01em; }',
'.rc-sec-code small { font-size:12px; font-weight:600; color:var(--mute); margin-left:8px; }',
'.rc-sec-name { font-weight:600; }',
'.rc-sec-fac { color:var(--mute); font-size:13px; }',
'.rc-sec-stats { font-size:12px; color:var(--mute); margin-top:4px; }',
'.rc-sec-stats em { color:var(--A); font-style:normal; font-weight:700; }',
'',
'/* timeline */',
'.rc-start { display:flex; flex-wrap:wrap; align-items:center; gap:8px; background:#FFFBEB; border:1px dashed var(--gold);',
'  border-radius:12px; padding:10px 12px; margin-bottom:10px; }',
'.rc-start-title { font-weight:700; color:#8A6100; margin-right:6px; }',
'.rc-start select, .rc-start input { border:1px solid var(--line); border-radius:8px; padding:6px 10px; font:inherit; background:#fff; }',
'.rc-start input { flex:1; min-width:160px; }',
'.rc-pills { display:flex; gap:10px; overflow-x:auto; padding:4px 2px 10px; scroll-snap-type:x mandatory; }',
'.rc-pill { flex:0 0 auto; width:104px; scroll-snap-align:start; background:#fff; border:1px solid var(--line); border-radius:14px;',
'  padding:10px 8px; cursor:pointer; display:flex; flex-direction:column; align-items:center; gap:2px; position:relative; }',
'.rc-pill:hover { border-color:var(--navy2); }',
'.rc-pill-no { font-size:11px; color:var(--mute); font-weight:700; }',
'.rc-pill-day { font-size:26px; font-weight:800; line-height:1; color:var(--navy); }',
'.rc-pill-mon { font-size:11px; color:var(--mute); }',
'.rc-pill-type { font-size:11px; font-weight:600; }',
'.rc-pill-state { font-size:11px; margin-top:4px; padding:2px 8px; border-radius:999px; background:#E6F4EA; color:#1E7B34; }',
'.rc-pill.is-partial .rc-pill-state { background:#FFF4D6; color:#8A6100; }',
'.rc-pill.is-future { background:#F8F9FB; }',
'.rc-pill.is-future .rc-pill-state { background:#EEF1F5; color:var(--mute); }',
'.rc-pill.is-cancel { opacity:.55; }',
'.rc-pill.is-cancel .rc-pill-day { text-decoration:line-through; }',
'.rc-pill.is-cancel .rc-pill-state { background:#EEF1F5; color:var(--mute); }',
'.rc-pill.is-today::after { content:''TODAY''; position:absolute; top:-8px; right:8px; background:var(--gold); color:#fff;',
'  font-size:9px; font-weight:800; padding:2px 6px; border-radius:6px; letter-spacing:.05em; }',
'.rc-pill.is-on { background:var(--navy); border-color:var(--navy); }',
'.rc-pill.is-on .rc-pill-day, .rc-pill.is-on .rc-pill-no, .rc-pill.is-on .rc-pill-mon, .rc-pill.is-on .rc-pill-type { color:#fff; }',
'',
'/* board */',
'.rc-board { background:#fff; border:1px solid var(--line); border-radius:16px; padding:18px; }',
'.rc-empty { text-align:center; color:var(--mute); padding:40px 10px; }',
'.rc-empty .fa { font-size:34px; color:var(--gold); }',
'.rc-head { display:flex; flex-wrap:wrap; justify-content:space-between; gap:12px; align-items:flex-end; }',
'.rc-kicker { font-size:12px; font-weight:700; letter-spacing:.05em; text-transform:uppercase; color:var(--gold); }',
'.rc-title { margin:2px 0; font-size:24px; color:var(--navy); }',
'.rc-topic { color:var(--mute); }',
'.rc-tools { display:flex; flex-wrap:wrap; gap:8px; align-items:center; }',
'.rc-search { border:1px solid var(--line); border-radius:10px; padding:8px 12px; min-width:190px; font:inherit; }',
'.rc-btn { border:1px solid var(--line); background:#fff; border-radius:10px; padding:8px 14px; font:inherit; font-weight:600;',
'  cursor:pointer; color:var(--ink); display:inline-flex; align-items:center; gap:6px; }',
'.rc-btn:hover:not([disabled]) { border-color:var(--navy2); }',
'.rc-btn[disabled] { opacity:.45; cursor:not-allowed; }',
'.rc-btn--navy { background:var(--navy); color:#fff; border-color:var(--navy); }',
'.rc-btn--gold { background:var(--gold); color:#fff; border-color:var(--gold); }',
'.rc-banner { margin-top:12px; padding:10px 14px; border-radius:10px; background:#EEF1F5; color:var(--ink); }',
'.rc-banner--lock { background:#FFF4D6; color:#8A6100; }',
'.rc-legend { margin:12px 0; font-size:12.5px; color:var(--mute); }',
'.rc-legend kbd, .rc-roll kbd { border:1px solid var(--line); border-bottom-width:2px; border-radius:5px; padding:0 5px; font-size:11px;',
'  background:#fff; color:var(--ink); font-family:inherit; }',
'',
'/* shared avatar / meter pieces */',
'.rc-av { width:36px; height:36px; border-radius:50%; display:grid; place-items:center; font-weight:800; color:#fff; background:var(--c); font-size:13px; flex:none; }',
'.rc-who { display:flex; flex-direction:column; justify-content:center; min-width:0; }',
'.rc-nm { font-weight:700; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; }',
'.rc-id { font-size:12px; color:var(--mute); font-family:ui-monospace,Menlo,Consolas,monospace; }',
'.rc-meter { display:block; position:relative; width:100%; height:7px; border-radius:999px; background:#EEF1F5; }',
'.rc-meter i { display:block; height:100%; border-radius:999px; background:var(--P); }',
'.rc-meter--warn i { background:var(--L); }',
'.rc-meter--bad i { background:var(--A); }',
'.rc-meter em { position:absolute; top:-3px; width:2px; height:13px; background:var(--ink); opacity:.55; }',
'.rc-pct { font-size:12.5px; color:var(--mute); display:flex; flex-wrap:wrap; gap:6px; align-items:center; }',
'.rc-pct b { color:var(--ink); }',
'.rc-flag { font-size:11px; font-weight:700; padding:1px 7px; border-radius:6px; }',
'.rc-flag--bad { background:#FDE8E8; color:#B42318; }',
'.rc-flag--warn { background:#FFF4D6; color:#8A6100; }',
'',
'/* dock */',
'.rc-dock { position:fixed; left:0; right:0; bottom:0; z-index:500; background:var(--navy); color:#fff;',
'  box-shadow:0 -6px 24px rgba(0,0,0,.18); }',
'.rc-dock-bar { display:flex; height:6px; }',
'.rc-seg--Present { background:var(--P); } .rc-seg--Late { background:var(--L); } .rc-seg--Absent { background:var(--A); }',
'.rc-seg--Excused { background:var(--E); } .rc-seg--None { background:var(--N); }',
'.rc-dock-row { display:flex; flex-wrap:wrap; justify-content:space-between; align-items:center; gap:10px; padding:10px 24px; }',
'.rc-counts { display:flex; flex-wrap:wrap; gap:16px; font-size:13px; }',
'.rc-dot { display:inline-block; width:9px; height:9px; border-radius:50%; margin-right:6px; }',
'.rc-dot--Present { background:var(--P); } .rc-dot--Late { background:var(--L); } .rc-dot--Absent { background:var(--A); }',
'.rc-dot--Excused { background:var(--E); } .rc-dot--None { background:var(--N); }',
'.rc-risk { color:#FFD7D3; font-weight:700; }',
'.rc-save { display:flex; align-items:center; gap:12px; }',
'.rc-pending { font-size:13px; opacity:.85; }',
'.rc-dock .rc-btn--gold[disabled] { opacity:.4; }',
'',
'/* roll call overlay */',
'body.rc-noscroll { overflow:hidden; }',
'.rc-roll { position:fixed; inset:0; z-index:1000; background:linear-gradient(160deg,#14273F,#1F3A5F 60%,#2B4C7E);',
'  color:#fff; display:flex; flex-direction:column; align-items:center; padding:20px; }',
'.rc-roll[hidden] { display:none; }',
'.rc-roll-top { width:100%; max-width:760px; display:flex; justify-content:space-between; align-items:center; font-size:14px; opacity:.9; }',
'.rc-roll-x { background:none; border:0; color:#fff; font-size:30px; cursor:pointer; line-height:1; }',
'.rc-roll-progress { width:100%; max-width:760px; height:4px; background:rgba(255,255,255,.15); border-radius:4px; margin:12px 0 28px; }',
'.rc-roll-progress i { display:block; height:100%; background:var(--gold); border-radius:4px; transition:width .2s; }',
'.rc-roll-card { width:100%; max-width:760px; text-align:center; display:flex; flex-direction:column; align-items:center; gap:8px; }',
'.rc-roll-av { width:110px; height:110px; border-radius:50%; display:grid; place-items:center; font-size:40px; font-weight:800;',
'  background:rgba(255,255,255,.12); border:3px solid var(--gold); }',
'.rc-roll-card h3 { font-size:40px; margin:10px 0 0; line-height:1.1; color:#fff; }',
'.rc-roll-id { font-family:ui-monospace,Menlo,Consolas,monospace; opacity:.8; font-size:16px; }',
'.rc-roll-pct { margin-top:6px; padding:6px 14px; border-radius:999px; background:rgba(255,255,255,.1); font-size:14px; }',
'.rc-roll-pct--bad { background:rgba(217,45,32,.35); }',
'.rc-roll-pct--warn { background:rgba(224,161,0,.35); }',
'.rc-roll-btns { display:grid; grid-template-columns:repeat(3,1fr); gap:12px; width:100%; margin-top:26px; }',
'.rc-roll-btn { border:2px solid rgba(255,255,255,.25); background:rgba(255,255,255,.06); color:#fff; border-radius:16px;',
'  padding:18px 8px; font:inherit; font-size:18px; font-weight:700; cursor:pointer; display:flex; flex-direction:column; align-items:center; gap:8px; }',
'.rc-roll-btn kbd { font-size:13px; }',
'.rc-roll-btn--Present:hover, .rc-roll-btn--Present.is-on { background:var(--P); border-color:var(--P); }',
'.rc-roll-btn--Late:hover, .rc-roll-btn--Late.is-on { background:var(--L); border-color:var(--L); }',
'.rc-roll-btn--Absent:hover, .rc-roll-btn--Absent.is-on { background:var(--A); border-color:var(--A); }',
'.rc-roll-btn--Excused:hover, .rc-roll-btn--Excused.is-on { background:var(--E); border-color:var(--E); }',
'.rc-roll-nav { width:100%; display:flex; justify-content:space-between; align-items:center; margin-top:22px; font-size:13px; opacity:.85; }',
'.rc-roll-nav .rc-btn { background:transparent; color:#fff; border-color:rgba(255,255,255,.3); }',
'.rc-roll-done .fa { font-size:64px; color:var(--gold); }',
'.rc-roll-done h3 { font-size:32px; }',
'.rc-roll-actions { display:flex; gap:10px; margin-top:14px; }',
'.rc-roll-actions .rc-btn:not(.rc-btn--gold) { background:transparent; color:#fff; border-color:rgba(255,255,255,.3); }',
'@media (max-width:640px) { .rc-roll-btns { grid-template-columns:repeat(3,1fr); } .rc-roll-card h3 { font-size:28px; } }',
'',
'/* single-line student rows */',
'.rc-list { display:flex; flex-direction:column; border:1px solid var(--line); border-radius:12px; overflow:hidden; }',
'.rc-row { --c:var(--N); display:grid; grid-template-columns:36px minmax(220px,1fr) minmax(200px,280px) auto; align-items:center;',
'  gap:14px; padding:10px 14px; background:#fff; border-left:4px solid var(--c); border-bottom:1px solid var(--line); position:relative; }',
'.rc-row:last-child { border-bottom:0; }',
'.rc-row:nth-child(even) { background:#FAFBFD; }',
'.rc-row:focus-visible { outline:3px solid rgba(31,58,95,.3); outline-offset:-3px; }',
'.rc-row[data-st="Present"] { --c:var(--P); }',
'.rc-row[data-st="Late"]    { --c:var(--L); }',
'.rc-row[data-st="Absent"]  { --c:var(--A); background:#FFF6F5; }',
'.rc-row[data-st="Excused"] { --c:var(--E); }',
'.rc-row[data-moved="Y"] .rc-nm::after { content:''edited''; margin-left:8px; font-size:10px; font-weight:700; color:#8A6100;',
'  background:#FFF4D6; padding:1px 6px; border-radius:6px; vertical-align:middle; }',
'.rc-rowpct { min-width:0; max-width:300px; }',
'.rc-rowpct { display:flex; flex-direction:column; gap:4px; }',
'#rc-app { padding-bottom:90px; }',
'.rc-mks { display:flex; align-items:center; gap:6px; justify-content:flex-end; flex-wrap:wrap; }',
'.rc-mk { min-width:84px; padding:7px 12px; border-radius:8px; border:1px solid var(--line); background:#fff; font:inherit;',
'  font-weight:600; font-size:13px; color:var(--ink); cursor:pointer; transition:background .1s, color .1s, border-color .1s; }',
'.rc-mk:hover:not([disabled]) { border-color:var(--c2, var(--navy2)); }',
'.rc-mk--Present { --c2:var(--P); } .rc-mk--Late { --c2:var(--L); } .rc-mk--Absent { --c2:var(--A); }',
'.rc-mk.is-on { background:var(--c2); border-color:var(--c2); color:#fff; }',
'.rc-mk[disabled] { opacity:.45; cursor:not-allowed; }',
'.rc-exc { font-size:11px; font-weight:700; color:var(--E); margin-top:2px; }',
'.rc-exc--none { color:var(--mute); }',
'@media (max-width:760px) {',
'  .rc-row { grid-template-columns:36px 1fr; }',
'  .rc-rowpct, .rc-mks { grid-column:1 / -1; }',
'  .rc-mks { justify-content:flex-start; }',
'}',
'',
'/* today-only start panel */',
'.rc-start-date { font-weight:600; color:var(--navy); background:#fff; border:1px solid var(--line); border-radius:8px; padding:6px 10px; }',
'.rc-start--open { background:#ECFDF3; border-color:#2E9E5B; border-style:solid; }',
'.rc-start--open .rc-start-title { color:#1E7B34; }',
'.rc-lockline { margin:4px 0 0; font-size:12.5px; color:var(--mute); }',
'',
'.rc-row .rc-reason { grid-column:2 / -1; display:flex; align-items:center; gap:8px; margin-top:8px; }',
'.rc-reason .fa { color:#8A6100; }',
'.rc-reason-in { flex:1; min-width:0; height:34px; border:1px solid #D9C27A; border-radius:8px; padding:0 10px; font:inherit; font-size:13px; background:#FFFBEA; color:#1B2430; }',
'.rc-reason-in[data-empty="Y"] { border-color:#C0392B; background:#FFF5F4; }',
'.rc-reason-in:focus { outline:2px solid #C9A227; outline-offset:1px; }',
'.rc-roll-reason { width:100%; margin-top:14px; }',
'.rc-roll-reason .rc-reason-in { width:100%; height:44px; font-size:15px; }',
''))
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'02'
,p_created_on=>wwv_flow_imp.dz('20261201120331Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201162150Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(19381009383746202876)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(16591144683579747802)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261201120331Z')
,p_updated_on=>wwv_flow_imp.dz('20261201120331Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18366660620344476920)
,p_plug_name=>'RC Command'
,p_static_id=>'rc-command'
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'RC_COMMAND'
,p_include_rowid_column=>false
,p_is_editable=>false
,p_plug_source_type=>'NATIVE_FORM'
,p_created_on=>wwv_flow_imp.dz('20261201160911Z')
,p_updated_on=>wwv_flow_imp.dz('20261201162150Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366660226933476916)
,p_name=>'RC Data Roster'
,p_static_id=>'rc_data_roster'
,p_region_name=>'rc_data_roster'
,p_template=>3374665444246510938
,p_display_sequence=>10
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_rc_roster WHERE session_id = :P20_SEL_SESSION ORDER BY ord, sort_name'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P20_SEL_SESSION'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161905Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366660355539476917)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366659810585476912)
,p_name=>'RC Data Sections'
,p_static_id=>'rc_data_sections'
,p_region_name=>'rc_data_sections'
,p_template=>3374665444246510938
,p_display_sequence=>10
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_rc_sections ORDER BY course_id, section_no'
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161905Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366659925027476913)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(18366660066499476914)
,p_name=>'RC Data Sessions'
,p_static_id=>'rc_data_sessions'
,p_region_name=>'rc_data_sessions'
,p_template=>3374665444246510938
,p_display_sequence=>10
,p_region_css_classes=>'u-hidden'
,p_region_template_options=>'#DEFAULT#'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>'SELECT j FROM v_rc_sessions WHERE section_id = :P20_SEL_SECTION ORDER BY session_no DESC'
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P20_SEL_SECTION'
,p_lazy_loading=>false
,p_query_row_template=>2542081983073888486
,p_query_num_rows=>1000
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'SHOW_ALL'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161905Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(18366660119862476915)
,p_query_column_id=>1
,p_column_alias=>'J'
,p_column_display_sequence=>10
,p_column_heading=>'J'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(18366658917956476903)
,p_plug_name=>'Roll Call Board'
,p_static_id=>'roll-call-board'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>3374665444246510938
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<div id="rc-app"></div>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201120602Z')
,p_updated_on=>wwv_flow_imp.dz('20261201120602Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18366661625672476930)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_button_name=>'SAVE'
,p_static_id=>'save'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Save attendance'
,p_button_execute_validations=>'N'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201161013Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161013Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(18366661518057476929)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_button_name=>'START'
,p_static_id=>'start'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Start class'
,p_button_execute_validations=>'N'
,p_database_action=>'INSERT'
,p_created_on=>wwv_flow_imp.dz('20261201161013Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161013Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(18366661987944476933)
,p_branch_name=>'Back to Take Attendance'
,p_branch_action=>'f?p=&APP_ID.:20:&SESSION.::&DEBUG.:::&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261201161013Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161013Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366660808523476922)
,p_name=>'P20_CMD'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'CMD'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201162150Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366662102208476935)
,p_name=>'P20_CMD_ID'
,p_source_data_type=>'NUMBER'
,p_is_primary_key=>true
,p_is_query_only=>true
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'CMD_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201162150Z')
,p_updated_on=>wwv_flow_imp.dz('20261201162150Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366661330879476927)
,p_name=>'P20_MARKS'
,p_source_data_type=>'CLOB'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'MARKS'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366660916066476923)
,p_name=>'P20_SECTION_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'SECTION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366660488598476918)
,p_name=>'P20_SEL_SECTION'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366658917956476903)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160752Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366660511671476919)
,p_name=>'P20_SEL_SESSION'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366658917956476903)
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160911Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160911Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366661067212476924)
,p_name=>'P20_SESSION_ID'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'SESSION_ID'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366661180585476925)
,p_name=>'P20_SESSION_TYPE'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'SESSION_TYPE'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(18366661242286476926)
,p_name=>'P20_TOPIC'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_item_source_plug_id=>wwv_flow_imp.id(18366660620344476920)
,p_source=>'TOPIC'
,p_display_as=>'NATIVE_HIDDEN'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261201160912Z')
,p_updated_on=>wwv_flow_imp.dz('20261201160912Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18366661813720476932)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(18366660620344476920)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Save attendance'
,p_static_id=>'save-attendance'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'N',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18366661625672476930)
,p_process_success_message=>'Attendance saved. Every change is recorded in the audit log.'
,p_internal_uid=>18366661813720476932
,p_created_on=>wwv_flow_imp.dz('20261201161013Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161013Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(18366661721030476931)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(18366660620344476920)
,p_process_type=>'NATIVE_FORM_DML'
,p_process_name=>'Start class'
,p_static_id=>'start-class'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'N',
  'prevent_lost_updates', 'N',
  'return_primary_keys_after_insert', 'N',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(18366661518057476929)
,p_process_success_message=>'Class started. Mark every student, then save.'
,p_internal_uid=>18366661721030476931
,p_created_on=>wwv_flow_imp.dz('20261201161013Z')
,p_updated_on=>wwv_flow_imp.dz('20261201161013Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'EWU Attendance - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261201161310Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_last_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(16591156374339747952)
,p_plug_name=>'EWU Attendance'
,p_static_id=>'ewu-attendance'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(16591158032866747989)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(16591156374339747952)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591157264743747967)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(16591156374339747952)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591157729930747979)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(16591156374339747952)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(16591156832341747966)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(16591156374339747952)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16591162160454748026)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16591162160454748026
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16591158408211747990)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16591158408211747990
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16591159413835747992)
,p_page_process_id=>wwv_flow_imp.id(16591158408211747990)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16591159937491747992)
,p_page_process_id=>wwv_flow_imp.id(16591158408211747990)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16591158904905747991)
,p_page_process_id=>wwv_flow_imp.id(16591158408211747990)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(16591160377526748002)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>16591160377526748002
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16591161397954748004)
,p_page_process_id=>wwv_flow_imp.id(16591160377526748002)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(16591160814995748003)
,p_page_process_id=>wwv_flow_imp.id(16591160377526748002)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261123220357Z')
,p_updated_on=>wwv_flow_imp.dz('20261123220357Z')
,p_created_by=>'2025-1-60-080@STD.EWUBD.EDU'
,p_updated_by=>'2025-1-60-080@STD.EWUBD.EDU'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
