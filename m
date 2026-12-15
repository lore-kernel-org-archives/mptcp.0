Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358392;
	b=nk2jatJXwtGs1l3+444yFVv8GMflM6uu+g+C98TiwXPXdHqWGp+DojbFU7w6xlYTIInz
	 h/5zlCZlEq/qqPavD4rJGZ64fMHkVlDN2GCHVwv3AHLXsGMOSiGw+fL4xE9Qs8cps6R4p
	 9gjojdFvRvmr3x1DRoVvbY9ZlTzyPsnUBohDRM5JZVi5xvcNFiyKCT6X3R8icz1oaTli5
	 BkxXog0Jz4hhMvJZ5FcyPcCVTrWx6Y1DeXpe6aIDedAsbJr1yJPJ0k7iUJsgMjVETcW89
	 2oDlfbVph3MQ1qsgvnuXjPyqJRSv4BSmwZTnuvyFeM2YV6SPyTVDQnxgtbNGtbyof/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358392;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3QGxonSKrcWdYwAy2u0dHISQQa+iVqMZJ7FO748BuMM=;
	b=CcBrGabnio5ieEzhy4TMlZ3YmS+TR9sZrDw4AhnDehqCpCM4m4ORz6F374JFHCDIWFmy
	 O598RNnTgvFRbjHcbn0E/qlds+m2v3DLDhjB9H0Tw8U+9MSrxgeTsBot76jSvB8Yp0Y1i
	 ck+RyrPY9u0mB25cwqK8PXbXP1Wj1hBKx+HIxzwHrPy0DtnrbYT8ySyTiGYH/aomPvqPl
	 Lch4fxhNtYUORYNvzkzI8VIMQeWaGRryUyKLvwbhGSjYhll0CY0kbLaccDIH6bzv6Ln0n
	 Cihkf4VubZEUWMe4bOk8UIrVYdRPo3Rz4L7Y1WL3lniCs1ot225efS6nIQeAURt3FWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCueu58b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3806606A31F
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCueu58b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D812F1F00936;
	Tue, 15 Dec 2026 18:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358391;
	bh=3QGxonSKrcWdYwAy2u0dHISQQa+iVqMZJ7FO748BuMM=;
	h=From:Subject:Date:To:Cc;
	b=RCueu58bGBt5qEVvUuY15K8QsYRbmhg5x+dhBKaQJjJbYzpkgiJxAaMPXcP2FcIyx
	 CYqRiuWPU1VGHnuf5xiwHvK3PP/NSEZEKZjIztQ7u3cPOYe+Owuo+EnNATLC60i/xU
	 OtkB4aA1tffkIeWqBXC7Zvr8w8CMLSfOrfE/bzmIOUnqea9pMZybniEvgPh4VtQoC8
	 Nv6GYbm8p2eyGw5+0+6y6YIfoGi8V0FELfGpKR3+qfwNRlZEfL2LyUaEscIyn9h/9h
	 LaPK9EiP2m85jPxNIfgkKuSuJE+1m6avw9JTZBlmIah/nKaHyxJj1u57JubWb+VzFe
	 d4RYXfKA5oqxg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v4 0/3] mptcp: options: MIB for invalid & drop
 suboptions
Date: Tue, 15 Dec 2026 19:12:58 +0100
Message-Id: <20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XP3W4CIRAF4FcxXEszDLCrXvkeTS9YHBV/2A1QY
 rPZdy+LSVOjXk6Y851hZJGCo8g2i5EFyi663pdBLRfMHo0/EHe7MjMEbKDFNb8OyQ786jrufDY
 X3g+JGysa0IAgWmAlOQTau1tVP9k94OmW2Nf9LX53J7JpZufto4upDz/1hCxqpratQb5sy4IDX
 ymjtbRaY9dszxQ8XT76cKgVGf8j6jWCBTEtAsidVQr1EyL/EAFv/p1lQRSu9gqN1E2rHpBpmn4
 BLc4tvl8BAAA=
X-Change-ID: 20260729-mptcp-mib-inval-opt-ac1605020170
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1716; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=tnddWZuf4fT8lVpohlzDHmgoy2SHx1LcR1ciuiIw84E=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVmw3shNLfZF15cvenwFTWZGnpS3kaK44myn6e9WbFU
 7uHPVrOHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNp42L472F9YOai2weapr/d
 fmozs/PCZaU5vwz/5nMnpmy96+T6K4Lhr2S80e5vl84uyKzf+bzJfX1jafiRz0kasUIXV1zgX+v
 jxAcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are a few improvements linked to the parsing of the MPTCP options:

- Patch 1: Move the only non-suboptions from the 'suboptions' field.

- Patch 2: Track invalid suboptions: unexpected suboptions combinations
  or invalid sizes.

- Patch 3: drop any previously parsed suboptions in case of invalidity.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4:
- Patch 2: count too short options and MP_TCPRST outside a TCP RST
  (Sashiko, Geliang), but not other MP_CAPABLE versions, nor IPv6
  ADD_ADDR when IPv6 is not supported (Clashiko).
- Link to v3: https://patch.msgid.link/20261029-mptcp-mib-inval-opt-v3-0-428f42a35674@kernel.org

Changes in v3:
- No changes, just a rebase with a simple conflict resolution.
- Link to v2: https://patch.msgid.link/20260904-mptcp-mib-inval-opt-v2-0-a72003dc4425@kernel.org

Changes in v2:
- Patch 3: break the while-loop, not the switch-case.
- Link to v1: https://patch.msgid.link/20260903-mptcp-mib-inval-opt-v1-0-84a553c552b6@kernel.org

---
Matthieu Baerts (NGI0) (3):
      mptcp: options: use a dedicated bit for csum reqd
      mptcp: options: track invalid suboptions
      mptcp: options: reset parsing in case of invalidity

 net/mptcp/mib.c      |   1 +
 net/mptcp/mib.h      |   1 +
 net/mptcp/options.c  | 116 ++++++++++++++++++++++++++++-----------------------
 net/mptcp/protocol.c |   2 +-
 net/mptcp/protocol.h |   8 ++--
 net/mptcp/subflow.c  |  12 +++---
 6 files changed, 76 insertions(+), 64 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260729-mptcp-mib-inval-opt-ac1605020170

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

