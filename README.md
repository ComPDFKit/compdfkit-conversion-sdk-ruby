# ComPDF Conversion SDK for Ruby

As part of the KDAN ecosystem, ComPDF Conversion SDK brings PDF document conversion to your Ruby applications. Convert PDF files into editable Office documents, images, HTML, and more — ideal for server-side processing, web application backends, and automation tasks that need reliable PDF transformation with full layout preservation.

> If you find this library helpful, please consider giving us a ⭐ **Star** on GitHub! Have feedback or questions? Join the conversation in our [Discussions](https://github.com/ComPDFKit/compdfkit-conversion-sdk-ruby/discussions).

**Supported Features**

* Convert PDF to Word (.docx)

* Convert PDF to Excel (.xlsx)

* Convert PDF to PowerPoint (.pptx)

* Convert PDF to HTML (.html)

* Convert PDF to CSV (.csv)

* Convert PDF to Image (.png, .jpg, .jpeg, .jpeg2000, .bmp, .tiff, .tga, .gif, .webp)

* Convert PDF to Plain Text (.txt)

* Convert PDF to Rich Text Format (.rtf)

* Convert PDF to Searchable PDF (.pdf)

* Convert PDF to Structured Data (.json)

* Convert PDF to Markdown (.md)

* Convert PDF to OFD (.ofd)

* Optical Character Recognition (OCR)

* Layout Analysis

* Table Recognition

## Table of Contents

* [Why ComPDF Conversion SDK](#why-compdf-conversion-sdk)

* [Conversion Quality Preview](#conversion-quality-preview)

* [Requirements](#requirements)

* [How to Run a Demo on Linux](#how-to-run-a-demo-on-linux)

* [Integration](#integration)

* [License and Free Trial](#license-and-free-trial)

* [Developer Guides for All Features](#developer-guides-for-all-features)

* [FAQ](#faq)

* [Changelog](#changelog)

* [Technical Support](#technical-support)

## Why ComPDF Conversion SDK

- **Mature Technology:** With years of technology accumulation, we have established a complete mechanism of product iteration to offer a continuous guarantee for product competitiveness.

- **High-Fidelity Conversion:** Designed to preserve layout, tables, text structure, and formatting in the output files.

- **AI-Enhanced Conversion:** Continuously improved for complex layout analysis, table recognition, OCR, and editable output.

- **Independent Intellectual Property Rights:** Our technology is independent and compliant with ISO, helping enterprises conduct international business without considering copyright risks.

- **High-quality Service:** We provide 24/7 professional one-to-one technical support, including onsite service and remote assistance via phone and email.

## Conversion Quality Preview

With **AI table recognition, AI layout analysis, and OCR capabilities**, ComPDF Conversion SDK delivers accurate PDF conversion results. Simply select the appropriate conversion parameters based on your document type to achieve accurate document reconstruction. Below, we demonstrate the power of the ComPDF Conversion SDK by converting PDFs to Word, Excel, or searchable PDF files. Contact us to get a demo and experience our product's performance firsthand.

![conversion sdk performance GIF](./Images/conversion%20sdk%20performance%20GIF.gif)

### Convert PDF to Word

ComPDF Conversion SDK accurately restores all content and images, complex structures, paragraph aggregation, natural reading order, text styles, bold formatting, fonts, multi‑column layouts, image-text positioning, ordered lists, and more. Get a fully editable Word document that looks exactly like the original PDF.

![conversion sdk performance GIF](./Images/Performance%20-%20PDF%20to%20Word.png)

### Convert PDF to Excel

Extract standard tables and borderless tables with precision, preserve the content and images inside table cells, and retain text styles such as bold and color. ComPDF Conversion SDK turns PDF tables into fully functional Excel spreadsheets without losing structure or formatting.

![Conversion SDK: PDF to Excel](./Images/Performance%20-%20PDF%20to%20Excel.png)

### Convert Scanned PDF to editable text

Convert scanned documents and scanned PDFs into searchable PDFs while perfectly preserving the original layout and formatting. Every word becomes searchable, locatable, and selectable – ready for copying just like native digital text.

![conversion sdk performance GIF](./Images/Performance%20-%20PDF%20to%20searchable%20PDF.png)

## Requirements

| Platform | System Requirements | Development Environment | Notice                                    |
| -------- | ------------------- | ----------------------- | ----------------------------------------- |
| Linux    | Linux x86_64        | Ruby 2.7 or higher      | Samples have been tested on Ubuntu 20.04. |

## How to Run a Demo on Linux

The Ruby SDK release package provides `samples/demo/demo.rb`. Run the commands from the package root directory that contains `doc/`, `lib/`, `resource/`, and `samples/`. When no input PDFs are specified, the demo converts the packaged sample PDFs in `samples/input_files` and writes output files to `samples/output_files`.

```shell
ruby samples/demo/demo.rb
```

You can also pass custom inputs and output directory:

```shell
ruby samples/demo/demo.rb \
  --output /tmp/compdf_ruby_demo_out \
  /path/to/input.pdf
```

Pass license information through command-line options:

```shell
ruby samples/demo/demo.rb \
  --license /path/to/license.xml \
  --device-id DEVICE_ID \
  --app-id com.example.application \
  --output /tmp/compdf_word_out \
  /path/to/input.pdf
```

Or through environment variables:

```shell
export COMPDFKIT_LICENSE="/path/to/license.xml"
export COMPDFKIT_DEVICE_ID="DEVICE_ID"
export COMPDFKIT_APP_ID="com.example.application"
ruby samples/demo/demo.rb --output /tmp/compdf_word_out /path/to/input.pdf
```



The demo defaults to the package resources when arguments are not provided:

- License: `samples/license.xml`, or `COMPDFKIT_LICENSE` / `COMPDF_LICENSE_KEY`.
- DocumentAI model: `resource/models/documentai.model`, or `COMPDFKIT_MODEL_PATH`.
- Input PDFs: `samples/input_files/word.pdf`, `samples/input_files/excel.pdf`, and `samples/input_files/powerpoint.pdf`.
- Output directory: `samples/output_files`.

The `demo.rb` sample also demonstrates multi-process PDF to Word conversion when explicit input PDFs are provided.

```shell
ruby samples/demo/demo.rb \
  --license /path/to/license.xml \
  --output /tmp/compdf_ruby_demo_out \
  --threads 2 \
  samples/input_files/word.pdf \
  samples/input_files/excel.pdf
```

To load a different DocumentAI model in the demo, pass `--model`:

```shell
ruby samples/demo/demo.rb \
  --output /tmp/compdf_ruby_demo_out \
  --model /path/to/documentai.model \
  /path/to/input.pdf
```

## Integration

### Install the Module

```ruby
require "compdfkit_conversion"
```

### Verify License and Initialize

```ruby
require "compdfkit_conversion"
code = ComPDFKitConversion::LibraryManager.license_verify("LICENSE_KEY", "DEVICE_ID", "APP_ID")
ComPDFKitConversion::LibraryManager.initialize_sdk
```

## License and Free Trial

### Get Free Trial License

[Contact our sales team](https://www.compdf.com/contact-sales) and we'll send you a 30-day free trial license for ComPDF Conversion SDK.

### Get Commercial License

ComPDF Conversion SDK is a commercial SDK that requires a license for application release. Any documents, sample code, or source code distribution from the released package of ComPDF to any third party is prohibited. To get commercial license for ComPDF Conversion SDK, feel free to [contact our sales team](https://www.compdf.com/contact-sales?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit).

For Ruby Conversion SDK, commercial licenses are verified through the SDK license verification API. In development mode, a license is bound to the developer device ID.

### Apply the License Key

If you haven't got a license key, please check out [how to obtain a license key](https://www.compdf.com/guides/conversion-sdk/ruby/requirements?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit). ComPDF Conversion SDK currently supports offline authentication to verify license keys.

*Learn more:* [*What is the authentication mechanism of ComPDF's license?*](https://www.compdf.com/faq/authentication-mechanism-of-compdfkit-license?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit)

**Copy the License Key:**

Accurately obtaining the license key is crucial for the application of the license.

1. In the email you received, locate the XML file containing the license key.
2. Open the XML file, and determine the license type based on the `<type>` field. If `<type>online</type>` is present, it indicates an online license. If `<type>offline</type>` is present or if the field is absent, it indicates an offline license.
3. Copy the value located at the `LICENSE_KEY` position within the `<key>LICENSE_KEY</key>` field. This is your license key.

**Apply the License Key**

Use `ComPDFKitConversion::LibraryManager.license_verify` before initializing the SDK and starting conversions.

```ruby
require "compdfkit_conversion"

license = "LICENSE_KEY"
device_id = "DEVICE_ID"
app_id = "com.example.application"

code = ComPDFKitConversion::LibraryManager.license_verify(license, device_id, app_id)
unless code == ComPDFKitConversion::ErrorCode::SUCCESS
  raise "license verification failed: #{code}"
end

ComPDFKitConversion::LibraryManager.initialize_sdk
```

## Developer Guides for All Features

ComPDF Conversion SDK provides a wide range of customizable conversion options, such as whether to include images or annotations in PDF documents during file conversion, enable OCR, perform layout analysis, and more. Explore the [guides](https://www.compdf.com/guides/conversion-sdk/ruby/overview?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit) for sample code and learn how to customize conversions for the following features.

- Initialize Library Resources

- Set DocumentAI Model

- Get Conversion Progress

- Cancel Conversion Task

- Select Page Range for Conversion

- Conversion Options: Contain Image & Annotation

- Page Layout Mode

- OCR

- Layout Analysis

- Table Recognition

- Use Custom AI Models via Callbacks

- Output Font Option

- 

- PDF to Word

- PDF to Excel

- PDF to PPT

- PDF to HTML

- PDF to CSV

- PDF to Image

- PDF to RTF

- PDF to TXT

- PDF to Searchable PDF

- PDF to OFD

- Releasing Library Resources
* Extract PDF to JSON

* Extract PDF to Markdown

### FAQ

* Does OCR work on x86 architecture?
  Currently, the OCR only works on x64 architecture.
- [More FAQ](https://www.compdf.com/faq?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit)

## Changelog

Go to our [changelog](https://www.compdf.com/conversion-sdk/changelog-ruby?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit) to keep up with the latest updates, improvements, and bug fixes.

## Technical Support

Thanks for your interest in ComPDF Conversion SDK, the easy-to-use and powerful development solution. If you encounter technical questions or bug issues when using ComPDF Conversion SDK, please submit the problem report to the [ComPDF team](mailto:support@compdf.com). More information as follows would help us to solve your problem:

- ComPDF Conversion SDK product and version.
- Your operating system and IDE version.
- Detailed descriptions of the problem.
- Any other related information, such as an error screenshot.

Home link: [https://www.compdf.com](https://www.compdf.com/?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit)

Technical Support: [https://www.compdf.com/support](https://www.compdf.com/support?utm_source=github&utm_medium=compdfkit-conversion-sdk-ruby&utm_campaign=compdfkit_conversion_sdk_ruby_repo&ref_platform_id=github_compdfkit)

Email: [support@compdf.com](mailto:support@compdf.com)


