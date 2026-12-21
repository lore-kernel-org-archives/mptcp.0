Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873227;
	b=2Wdi0zNmKSNAxppRvHB2izN/rHC09u7N6d973rypxoNzA2MagdMXWBACbpjZx2+0GICo
	 /H5aplnaqXQSb19tSRi0X4K454HNw4Sy5xQvPm9rpLO9UhqHWDOjgQP4N6Hyjtz7qjavn
	 SZEbycm5ikD+CNnph64LGYiLDPL1xUXhQ6+PwM2UZ4LUDYaMeX+nubNeU1knxMULH/qzB
	 fk3kzlFMSxDj6k3hH9QAbDZttZBjVKBwPWc17ioc+7H20in5WpsbyA+xTc0v2GoKASrWj
	 z7hsa6sDLja6fIi1lEzKtEo4DFfLY5AVeHkKEkCq3/uhjKuB+JzRgaeeS9Myqzv9xmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873227;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5zBLv6Q3qXNkFpzPOKATjpenehjA7x6Ov9Vnszh4Dp8=;
	b=h4trxNWRyzwjxiwq7ixBb4oCpAqz3LThae7p5KggPL6MoeSqdxZj9yvppAHFTC0pL36m
	 hifpj3CuS5OcndGi3tm5/PdpqqOeKzs/ZiHTujeGk/444rAHSkh2jHaEEJLokUC6IQQm6
	 1K9h6C0G9sGwU4KO5ZyMa0hKEsFLPxuw66QEhbZiSFSYmy5QVOp/wNGyH9QL0slVx8q4D
	 LHwxhTDcs5W5mncw44kU1WpnKwpbqRPHHyLsBWkLJwjU0yuYZ6gNIACqWutxVyXQqlv8n
	 LtOawYr231pdryTSnyFjZTQVQwWISOc4aDcD2vFB672/eRMhbuZ41YuNGfkODqD5P6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV1l7PtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7FE606A6AC
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 17:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UV1l7PtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D9A01F000DA;
	Mon, 21 Dec 2026 17:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873227;
	bh=5zBLv6Q3qXNkFpzPOKATjpenehjA7x6Ov9Vnszh4Dp8=;
	h=From:Subject:Date:To:Cc;
	b=UV1l7PtLYYY9AWgYriAqDnTn1dXiQhrxl7nsrHfFfOp120JS9D115xKnLEuvJgrig
	 BSQ+PCjDqLCDxKCkXNznQD5dmv9XSrmxYIEguA6nIAAlNKjQ6J8Xcb8nk9EhW8bptr
	 WwqlrX5tDc2eWDAQrpYykK20iw8FmaWZhGbHarOnVocKdJ2DemXOeBS7lcqF0IH/X6
	 32l3+vrUZud+1U4m3ReIgYU5sgYAMwJ8NHau1HE/21BpL5gTNfSfzo4WjicfY7GSGT
	 w5pfKa4ix+MMWfEmRM9dwh0QhWrXMaR/UevOR5k/7zMUu8lUef3a45zCaSoqarTp4f
	 mllnf1VaBk0iQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v7 0/3] mptcp: options: MIB for invalid & drop
 suboptions
Date: Mon, 21 Dec 2026 18:13:33 +0100
Message-Id: <20261221-mptcp-mib-inval-opt-v7-0-486072fc1958@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XQTW6DMBAF4KtEXtfVePwHWfUeVRfGDInbBJChV
 qqIu9cQqaWCLkf2+57HdzZQDDSw4+HOIqUwhK7Ng306MH927Yl4qPPMENCAxZJf+9H3/BoqHtr
 kLrzrR+68MKABQVhgOdlHasJtUV/ZI9DSbWRvj7Phs3onP87sfPschrGLX8sTklgyS1sJcrctC
 Q68UE5r6bXGyrx8UGzp8tzF01KRcI2ofQQz4iwCyNorhXqDyB9EwD97J5kRhUWj0EltrNog6hd
 BofcRNSNUSxBUV3VdbhC9Ruw+ojOinfDksSl96TeIWSEI+4jJiERpZWmpqJq/HztN0zfrf5eiL
 gIAAA==
X-Change-ID: 20260729-mptcp-mib-inval-opt-ac1605020170
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>, Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2715; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=kRi9enR/svNJEKwQM3IWsT43RU8U/MaqdVRscatfAIQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI149xfx9+sqfV7mxbY0/Wv51FonZyq1TerFStjA2blO
 7umfL3RUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBG3b4wMmyaJdLf5RKw4XtH+
 3zm/PCFQMXpOjfXyw0z9f9TSF/IEMzLc70ozjFM7731ZeMtU0Ss31z29cC00XN+oYvVxQ7XCExx
 cAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are a few improvements linked to the parsing of the MPTCP options:

- Patch 1: Move the only non-suboptions from the 'suboptions' field.

- Patch 2: Track invalid suboptions: unexpected suboptions combinations
  or invalid sizes.

- Patch 3: drop any previously parsed suboptions in case of invalidity.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v7:
- Patches 2-3: commit messages: only a DSS after the MP_CAPABLE is not
  invalid, and old Linux versions can also send such invalid options, in
  rare cases. (Clashiko)
- Link to v6: https://patch.msgid.link/20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org

Changes in v6:
- Patches 1 and 3: add Geliang's Reviewed-by tags, given on v3.
- Patch 2: a DSS next to the MP_CAPABLE in the 3rd ACK, as sent by the
  multipath-tcp.org kernel, is not invalid. (Clashiko)
- Patch 3: commit message: clarify which options are dropped, or kept,
  and who can send such invalid options. (Clashiko)
- Link to v5: https://patch.msgid.link/20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org

Changes in v5:
- Patch 2: don't count RM_ADDR with more than 8 IDs: valid, but not
  supported. (Sashiko, Clashiko)
- Patches 2-3: notes for the other comments from Sashiko.
- Link to v4: https://patch.msgid.link/20261215-mptcp-mib-inval-opt-v4-0-4ed301edbdd9@kernel.org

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
 net/mptcp/options.c  | 125 +++++++++++++++++++++++++++++----------------------
 net/mptcp/protocol.c |   2 +-
 net/mptcp/protocol.h |   8 ++--
 net/mptcp/subflow.c  |  12 ++---
 6 files changed, 84 insertions(+), 65 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260729-mptcp-mib-inval-opt-ac1605020170

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

