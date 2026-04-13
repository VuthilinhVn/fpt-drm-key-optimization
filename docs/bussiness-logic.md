# Bussiness Logic & Analytical Rules

## 🗝️ The DRM Key Model / Mô hình  DRM key / DRM Key 模型

###  🗝️ What is the key DRM? / DRM key la gi？ / 什么是DRM Key？
A DRM (Digital Rights Manager) key is a software liciense issued to a device(identified by its MAC address) that grants access to premium locked content on  FPT play. Without an active DRM key, the device cannot stream SVOD, TVOD, AVOD, K+, or Đặc Sắc content.

Khóa DRM( Digital Rights Manager) là một giấy phép phần mềm được cấp cho một thiết bị(nhận diện qua địa chỉ MAC), cho phép thiết bị truy cập vào các nội dung cao cấp bị khóa trên FPT Play. Nếu không có khóa DRM hoạt động, thiết bị sẽ không thể phát các gói nội dung SVOD, TVOD, AVOD, K+ hoặc Đặc Sắc.

DRM密钥（数字版权管理）是一种颁发给设备的软件可证（设备通过MAC地址识别），用于授权访问FPT Play上锁定的高级内容。若没有有效的DRM密钥，该设备将无法播放SVOD, TVOD, AVOD, K+ hoặc Đặc Sắc内容。


### ⚙️ Using DRM Key Rules / Quy tắc sử dụng DRM Key / 使用DRM Key 的规则
- Each unique MAC address holds exactly one DRM Key

 Mỗi thiết bị sử dụng một DRM Key

 每个MAC 使用一个DRM Key

- DRM Key can resable - one key has expire for many viewing session

  Khóa DRM có thể tái sử dụng - một khóa có thể xem nhiều lượt

 DRM密钥可以长期使用， 一个密钥可以用于多次

- The DRM Key pool can sharing - only current users need keys, not all subcribers

 Kho khóa DRM có thể chia sẻ - chỉ những người dùng đang xem mới cần khóa, không phải tất cả ngwoif dùng đều cần

 DRM 密钥库可以分享-只在线用户才需要密钥， 不是所有用户都需要。

 ### 🔍 DRM Content Sources / Nguồn nội dung bị khóa / 锁定内容来源
 
Not all locked content is native to the same table.

Không phải tất cả nội dung bị khóa đều bắt nguồn từ cùng một bảng

不是所有被锁定内容都来自同一个表。

| Sources | table_name | Notes |
|---|---|---|
|BHD Films | Log_BHD_MovieID | Filter to isDRM = 1 via JOIN with MV_PropertiesShowVN |
|FIM+ Content | Log_FimPlus_MovieID | Filter to isDRM = 1 via JOIN with MV_PropertiesShowVN |
| Phim Gói (K+/Đặc Sắc) | Log_Get_DRM_List | All records are DRM by definition; JOIN with CustomerService to validate subscriber status |












