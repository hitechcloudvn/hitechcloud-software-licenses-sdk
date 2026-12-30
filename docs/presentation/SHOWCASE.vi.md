<p align="center"><img src="images/banner-vi.png" alt="SDK HiTechCloud Software Licenses"></p>

# Showcase: SDK HiTechCloud Software Licenses

[English](SHOWCASE.md) · **Tiếng Việt** · [Về README](../../README.vi.md)

Trạng thái, chi tiết và khoá của bản quyền mua tại HiTechCloud, lấy bằng code.

Tải về: [PowerPoint](hitechcloud-software-licenses-sdk-vi.pptx) · [PDF](hitechcloud-software-licenses-sdk-vi.pdf)

## Có khoá ngay lúc dựng máy chủ

| Trước đây | Với dự án này |
| --- | --- |
| Khoá được chép từ cổng vào script cài đặt | Script cài đặt tự hỏi API để lấy khoá |
| Chỉ biết bản quyền hết hạn khi control panel bị khoá | Kiểm tra hằng ngày liệt kê bản quyền và ngày đến hạn |
| Mỗi ngôn ngữ trong công ty lại phải viết một client riêng | Một manifest sinh ra 11 client cùng nhóm hàm, cùng cách hoạt động |
| Mỗi script xử lý hết giờ và giới hạn tần suất một kiểu | Hết giờ sau 30 giây, thử lại tối đa 3 lần, lỗi có kiểu ở mọi ngôn ngữ |

## Dữ liệu bản quyền và vòng đời

<img src="images/features-vi.png" alt="Trạng thái; Chi tiết; Khoá; Gia hạn; Một API, 11 ngôn ngữ; Sandbox OTE">

## Cấp bản quyền cho máy chủ mới

<img src="images/flow-vi.png" alt="Đặt mua → Tìm → Đọc khoá → Kích hoạt">

## Kho mã gồm những gì

| Thành phần | Nhiệm vụ |
| --- | --- |
| 11 thư mục ngôn ngữ | Mã nguồn client, README, ví dụ và unit test cho từng ngôn ngữ |
| sdk-manifest.json | Mô tả API dùng để sinh mọi client: 13 endpoint |
| Nhóm endpoint: 3 | services, openProviderLicenses, softwareLicensing |
| hitechcloud-software-licenses-laravel | Gói Laravel riêng, xây trên client PHP |
| GitHub release | Gói đã build, mã kiểm tra và ghi chú thay đổi của từng phiên bản |

## Gọi API lần đầu trong vài phút

1. Tạo token cá nhân tại my.hitechcloud.vn (API & MCP)
2. Cài gói cho ngôn ngữ của bạn, xem bảng Cài đặt
3. Đặt HITECHCLOUD_TOKEN và HITECHCLOUD_ENV=ote
4. Chạy tệp mẫu trong thư mục examples của ngôn ngữ bạn dùng

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/software-licenses-sdk
cargo add hitechcloud-software-licenses

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-software-licenses-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Trước khi chạy thật

- **Không dùng cho phần mềm của bạn.** Muốn cấp bản quyền phần mềm tự viết, hãy dùng SDK HiTechCloud Licensing
- **Coi khoá là bí mật.** Không ghi khoá bản quyền vào log hay kết quả build
- **Chưa có trên mọi registry.** PHP và Rust có trên registry công khai; npm, PyPI, Maven, NuGet, RubyGems và pub.dev cài từ bản release

## Xem trước bài giới thiệu

[<img src="images/deck-vi.png" alt="Xem trước bài giới thiệu">](hitechcloud-software-licenses-sdk-vi.pdf)
