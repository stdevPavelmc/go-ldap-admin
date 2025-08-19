<div align="center">
<h1>Go Ldap Admin</h1>

[![Auth](https://img.shields.io/badge/Auth-eryajf-ff69b4)](https://github.com/eryajf)
[![Go Version](https://img.shields.io/github/go-mod/go-version/eryajf-world/go-ldap-admin)](https://github.com/eryajf/go-ldap-admin)
[![Gin Version](https://img.shields.io/badge/Gin-1.6.3-brightgreen)](https://github.com/eryajf/go-ldap-admin)
[![Gorm Version](https://img.shields.io/badge/Gorm-1.24.5-brightgreen)](https://github.com/eryajf/go-ldap-admin)
[![GitHub Pull Requests](https://img.shields.io/github/stars/eryajf/go-ldap-admin)](https://github.com/eryajf/go-ldap-admin/stargazers)
[![HitCount](https://views.whatilearened.today/views/github/eryajf/go-ldap-admin.svg)](https://github.com/eryajf/go-ldap-admin)
[![GitHub license](https://img.shields.io/github/license/eryajf/go-ldap-admin)](https://github.com/eryajf/go-ldap-admin/blob/main/LICENSE)
[![Commits](https://img.shields.io/github/commit-activity/m/eryajf/go-ldap-admin?color=ffff00)](https://github.com/eryajf/go-ldap-admin/commits/main)

<p> 🌉 OpenLDAP backend management project based on Go+Vue 🌉</p>

<img src="https://cdn.jsdelivr.net/gh/eryajf/tu@main/img/image_20240420_214408.gif" width="800"  height="3">
</div><br>

<p align="center">
  <a href="" rel="noopener">
 <img src="https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220614_131521.jpg" alt="Project logo"></a>
</p>

<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**

- [ℹ️ Project Introduction](#ℹ️-project-introduction)
- [🏊 Online Demo](#🏊-online-demo)
- [👨‍💻 Project Repository](#👨‍💻-project-repository)
- [🔗 Documentation Links](#🔗-documentation-links)
- [🐳 Docker Deployment](#🐳-docker-deployment)
- [🤝 Sponsors](#🤝-sponsors)
- [🥰 Acknowledgements](#🥰-acknowledgements)
- [🤗 Additional Information](#🤗-additional-information)
- [🤑 Donations](#🤑-donations)
- [📝 Usage Records](#📝-usage-records)
- [💎 Excellent Software Recommendations](#💎-excellent-software-recommendations)
- [🤝 Contributors](#🤝-contributors)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

## ℹ️ Project Introduction

`go-ldap-admin` aims to provide a simple, easy-to-use, clear, and aesthetically pleasing modern management backend for the `OpenLDAP` server.

> In addition to providing management capabilities for `OpenLDAP`, it supports integration with `DingTalk`, `WeChat Work`, and `Feishu`. Users can choose to manually or automatically synchronize organizational structures and employee information to the platform, making the `go-ldap-admin` project a bridge between enterprise IM and internal applications.

## 🏊 Online Demo

Online demo address:

- URL: [http://61.171.114.86:8888](http://61.171.114.86:8888)
- Login credentials: admin/123456

> The online environment may be unstable. If you encounter access issues or data errors, please contact me for repairs. Please do not enter any sensitive personal information.


**Page Function Overview:**

|    ![Login Page](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165411.png)    | ![Home Page](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165545.png)      |
| :----------------------------------------------------------------------------------: | --------------------------------------------------------------------------------- |
|   ![User Management](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165623.png)   | ![Group Management](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165701.png)  |
| ![Field Relationship Management](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165853.png) | ![Menu Management](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_165954.png)  |
|   ![API Management](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_170015.png)   | ![Operation Logs](https://cdn.jsdelivr.net/gh/eryajf/tu/img/image_20220724_170035.png)  |
|  ![swag](https://cdn.jsdelivr.net/gh/eryajf/tu@main/img/image_20240521_213841.png)   | ![swag](https://cdn.jsdelivr.net/gh/eryajf/tu@main/img/image_20240521_214025.png) |

## 👨‍💻 Project Repository

| Category |                     GitHub                     |                        Gitee                        |
| :--: | :--------------------------------------------: | :-------------------------------------------------: |
| Backend |  https://github.com/eryajf/go-ldap-admin.git   |  https://gitee.com/eryajf-world/go-ldap-admin.git   |
| Frontend | https://github.com/eryajf/go-ldap-admin-ui.git | https://gitee.com/eryajf-world/go-ldap-admin-ui.git |

## 🔗 Documentation Links

Project-related introductions, usage, best practices, and other related content will be presented in the official documentation. If you have any questions, please read the official documentation first. Below are some commonly used quick links.

- [Official Website](http://ldapdoc.eryajf.net)
- [Project Background](http://ldapdoc.eryajf.net/pages/101948/)
- [Quick Start](http://ldapdoc.eryajf.net/pages/706e78/)
- [Feature Overview](http://ldapdoc.eryajf.net/pages/7a40de/)
- [Local Development](http://ldapdoc.eryajf.net/pages/cb7497/)

> **Note:**
>
> - The deployment and use of this project require you to have a certain understanding of OpenLDAP. If you want to configure IM synchronization, you may also need some Go basics for debugging (in case of exceptions).
> - The documentation is already quite detailed, and all topics covered in the documentation will no longer be provided as free services. If you encounter problems during installation and deployment, you can seek support through [paid services](http://ldapdoc.eryajf.net/pages/7eab1c/).

## 🐳 Docker Deployment

This project can be easily deployed using Docker and Docker Compose. We provide a Docker setup based on Ubuntu 24.04 with all configuration options available as environment variables.

### Quick Start with Docker

1. Clone the repository:
   ```bash
   git clone https://github.com/stdevPavelmc/go-ldap-admin.git
   cd go-ldap-admin
   ```

2. Create a `.env` file from the example:
   ```bash
   cp .env.example .env
   ```

3. Edit the `.env` file to customize your configuration

4. Start the services:
   ```bash
   docker-compose up -d
   ```

5. Access the application at http://localhost:8888 (or the port you configured)

For detailed instructions on Docker deployment, configuration options, and troubleshooting, please refer to the [Docker Deployment Guide](./README.docker.md).

## 🤝 Sponsors

[![](https://cdn.jsdelivr.net/gh/eryajf/tu@main/img/image_20241231_214509.webp)](https://gpt302.saaslink.net/fGvlvo/)

> [302.AI](https://gpt302.saaslink.net/fGvlvo) is a pay-as-you-go one-stop enterprise-level AI application platform, open platform, and open-source ecosystem.
>
> - [Click to register](https://gpt302.saaslink.net/fGvlvo): Get 1 PTC (1 PTC = 1 USD, approximately 7 RMB) token immediately.
> - Integrates the latest and most comprehensive AI models and brands, including but not limited to language models, image models, voice models, and video models.
> - Develops deep applications on basic models, making it easy for even novice users to get started without a learning curve.
> - Zero monthly fee, all features pay-as-you-go, fully open, with truly low entry barriers and high upper limits.
> - Innovative usage model, management and usage separation, oriented towards teams and SMEs, one person manages, multiple people use.
> - All AI capabilities provide API access, all applications support open source and customization (in progress).
> - Powerful development team, releasing 2-3 new applications every week, with platform features updated daily.

## 🥰 Acknowledgements

Thanks to the following excellent projects, without which go-ldap-admin would not be possible:

- Backend Technology Stack
  - [Gin-v1.6.3](https://github.com/gin-gonic/gin)
  - [Gorm-v1.24.5](https://github.com/go-gorm/gorm)
  - [Sqlite-v1.7.0](https://github.com/glebarez/sqlite)
  - [Go-ldap-v3.4.2](https://github.com/go-ldap/ldap)
  - [Casbin-v2.22.0](https://github.com/casbin/casbin)
- Frontend Technology Stack

  - [axios](https://github.com/axios/axios)
  - [element-ui](https://github.com/ElemeFE/element)

- Additional Thanks
  - [go-web-mini](https://github.com/gnimli/go-web-mini): The project was rebuilt based on this project, thanks to the author's contribution.
  - Thanks to [nangongchengfeng](https://github.com/nangongchengfeng) for submitting the [swagger](https://github.com/eryajf/go-ldap-admin/pull/345) functionality.

## 🤗 Additional Information

- If you think the project is good, please give it a ⭐️star⭐️!
- If you have other ideas or needs, feel free to discuss them in the issues!

## 🤑 Donations

If you find this project helpful, you can buy the author a coffee ☕ [Click here](http://ldapdoc.eryajf.net/pages/2b6725/)

## 📝 Usage Records

If your company is using this project, please leave your footprint here, thanks for your support 🥳 [Click here](https://github.com/eryajf/go-ldap-admin/issues/18)

## 💎 Excellent Software Recommendations

- [🦄 TenSunS: Efficient and easy-to-use Consul Web operations platform](https://github.com/starsliao/TenSunS)
- [Next Terminal: A simple, user-friendly, and secure open-source interactive audit bastion system](https://github.com/dushixiang/next-terminal)

## 🤝 Contributors

<!-- readme: collaborators,contributors -start -->
<table>
<tr>
    <td align="center">
        <a href="https://github.com/eryajf">
            <img src="https://avatars.githubusercontent.com/u/33259379?v=4" width="100;" alt="eryajf"/>
            <br />
            <sub><b>Eryajf</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/xinyuandd">
            <img src="https://avatars.githubusercontent.com/u/3397848?v=4" width="100;" alt="xinyuandd"/>
            <br />
            <sub><b>Xinyuandd</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/RoninZc">
            <img src="https://avatars.githubusercontent.com/u/48718694?v=4" width="100;" alt="RoninZc"/>
            <br />
            <sub><b>Ronin_Zc</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/wang-xiaowu">
            <img src="https://avatars.githubusercontent.com/u/44340137?v=4" width="100;" alt="wang-xiaowu"/>
            <br />
            <sub><b>Xiaowu</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/nangongchengfeng">
            <img src="https://avatars.githubusercontent.com/u/46562911?v=4" width="100;" alt="nangongchengfeng"/>
            <br />
            <sub><b>Nangongchengfeng</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/huxiangquan">
            <img src="https://avatars.githubusercontent.com/u/52623921?v=4" width="100;" alt="huxiangquan"/>
            <br />
            <sub><b>Null</b></sub>
        </a>
    </td></tr>
<tr>
    <td align="center">
        <a href="https://github.com/0x0034">
            <img src="https://avatars.githubusercontent.com/u/39284250?v=4" width="100;" alt="0x0034"/>
            <br />
            <sub><b>0x0034</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/Pepperpotato">
            <img src="https://avatars.githubusercontent.com/u/49708116?v=4" width="100;" alt="Pepperpotato"/>
            <br />
            <sub><b>Null</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/Foustdg">
            <img src="https://avatars.githubusercontent.com/u/20092889?v=4" width="100;" alt="Foustdg"/>
            <br />
            <sub><b>YD-SUN</b></sub>
        </a>
    </td>
    <td align="center">
        <a href="https://github.com/ckyoung123421">
            <img src="https://avatars.githubusercontent.com/u/16368382?v=4" width="100;" alt="ckyoung123421"/>
            <br />
            <sub><b>Ckyoung123421</b></sub>
        </a>
    </td></tr>
</table>
<!-- readme: collaborators,contributors -end -->

