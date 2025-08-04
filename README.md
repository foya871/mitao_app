<!--
 * @Author: wangdazhuang
 * @Date: 2024-09-27 20:48:32
 * @LastEditTime: 2024-10-12 11:57:22
 * @LastEditors: wangdazhuang
 * @Description:
 * @FilePath: /mitao_app/README.md
-->

# mitao_app

cd 到当前路径
flutter pub get
dart run build_runner watch --delete-conflicting-outputs
然后再 flutter run

当在 ios 设备或者模拟器上 run 不起来的时候 cd 到 ios 目录下 并运行 pod install 命令，
如果还是运行不起来的话，cd 到 ios 目录下 删除 Podfile.lock 然后再运行 pod install

关于在 web 上运行调试的注意事项:

lib > src > http 目录下的两个文件

1.porxy.dart

/前端页面访问本地域名 将这里改成自己的本地 IP 地址
const String localHost = '192.168.1.248';

/// 要访问的服务端 api 地址
String realHttpURL = 'http://118.107.45.22:9754';

2.environment_service

kbaseAPI 改成自己的本地 IP+代理端口号：

http://192.168.1.248:5270

3.运行 dart run porxy.dart 然后再启动 web 调试
