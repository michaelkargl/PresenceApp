```mermaid
classDiagram

class SettingWidget {

}
class SettingsPage
class SettingBuilder
class AppSettingBloc
class MqttBloc
class SettingBloc
class SettingRepository
class AppDatabase

SettingsPage --> AppSettingBloc
AppSettingBloc --> SettingBuilder
SettingBuilder ..> SettingWidget: Create
AppSettingBloc -->"*" SettingBloc
MqttBloc --> AppSettingBloc
SettingsPage -->"*" SettingWidget
SettingWidget -->"1" SettingBloc
SettingBloc -->"1" SettingRepository
SettingRepository -->"1" AppDatabase

```