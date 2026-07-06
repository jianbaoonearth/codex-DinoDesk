import Foundation

public enum ParkSettingsShellDescriptor {
    public static let defaultRows: [SettingRowDescriptor] = [
        SettingRowDescriptor(
            title: "午饭时间",
            value: "12:00 - 13:30",
            helperText: "默认窗口",
            symbolName: "sun.max.fill",
            isEnabled: true
        ),
        SettingRowDescriptor(
            title: "晚饭时间",
            value: "18:00 - 20:00",
            helperText: "默认窗口",
            symbolName: "moon.stars.fill",
            isEnabled: true
        ),
        SettingRowDescriptor(
            title: "声音提醒",
            value: "开启",
            helperText: "使用短音效",
            symbolName: "speaker.wave.2.fill",
            isEnabled: true
        ),
        SettingRowDescriptor(
            title: "系统通知兜底",
            value: "关闭",
            helperText: "默认关闭",
            symbolName: "bell.fill",
            isEnabled: true
        ),
        SettingRowDescriptor(
            title: "随机访客",
            value: "开启",
            helperText: "低打扰出现",
            symbolName: "leaf.fill",
            isEnabled: true
        ),
        SettingRowDescriptor(
            title: "启动项",
            value: "关闭",
            helperText: "默认关闭",
            symbolName: "power",
            isEnabled: true
        )
    ]
}
