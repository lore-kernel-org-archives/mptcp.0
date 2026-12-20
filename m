Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764010;
	b=QD60FC2URLxdJD9oj5rNy9t0BuVAO7XncgLS8AAKJGlTs7YCk0xRdvvDD0Kl7qFBcZ9/
	 7UjvIzF9e3VCubeLXeI3HO+s/WZvPfYvQHwv7chgTy1eVJjWUWNKjQFVkYJUggAIY49RD
	 +RhiznqdYTeqyrcY5wkAfqMLdobKnoC4sgGy7Djn1CMP4VwUBkxRTU7g5iINvoelZDz85
	 3M9BZ5ifOtpdxWPCggqRnRM9gIMnwW4iDP6eSBTTg6swypcWDSuX03RhFMvlWAuJiW3Su
	 gluFhJ5QVT2MGGJQhhvrfxIPVt0ABP13/1RKFsJCBzJFtrzM1lxEDqjHEmsOJTH4kOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764010;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=N3PvodSUiOu6exx/saGx+Du4E9BrUQVrbduvMh/N9IY=;
	b=1KQJ6OpqvhGgfqtaXVSyJWG8PlQ9lVzbO921mrzdoW7XzSJ4VFyyetgEO8KDoQ7h91sI
	 3hqhG7OEu39ISA55S7KIkVD+qYK9yfEQoMRtHYa1NaJrJuQh09CcA5he8BmJ4IOXibXkH
	 5Ai3XllYUCu596/HMnnk8MTXO4W364Dr96/PVQip6PI531eVihRoV+tsasMDg7maNrZfF
	 iqZacHFYaFvO2RrIL9DkMUgFeMyCUuTPih+YpK93CHsYXWs0AuBPZGMruiQpabi16ZY9p
	 UMaaIJh18gF0sM0U9VOzQjoqbclpSEihunjTbAr5vOOmeExAIWB8rYxPYzv9nWp5lnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBAsCH+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5406E606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 10:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBAsCH+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426A41F000D9;
	Sun, 20 Dec 2026 10:53:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764010;
	bh=N3PvodSUiOu6exx/saGx+Du4E9BrUQVrbduvMh/N9IY=;
	h=From:Subject:Date:To:Cc;
	b=lBAsCH+S8tfBWGPIZdK0tqnjgl7nNgMCrTNzQjp1IxQk/n7S1eN90XpxsT2FgXecI
	 oyjtdLxegUnO9UmkO6nbcfRRCso0VEv4qwnG+NRb4T6ZeMu12bEy9FZ3bANCEjnlDD
	 y6wEhRipLclTTLDtQvgFmqNC4GUyoaAeDVpOMo46q1Eb46ti0YFmBNrdBYZd2XHV64
	 qDaUz6Wkpw3SUc6+kNj1Rra8JdBVi3Z4Kphx522lr81PH4f373TNkVW1Yk1Zp71m98
	 z3uqjVEA++97kn/sejKjRQkK0fXxyPOPNbJvhduOH6NbtV9Xy4S4VAKGEz4DHzQCVt
	 ArJhWGWjOVhxg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v6 0/3] mptcp: options: MIB for invalid & drop
 suboptions
Date: Sun, 20 Dec 2026 11:53:20 +0100
Message-Id: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPwW6DMAwG4Fepcl4mx4mh9LT3mHYIiWmztYACi
 zpVvPsClbZOsKMV/9/v3MTAMfAgDrubiJzCELo2D8XTTriTbY8sg8+zQMACSqzkpR9dLy+hlqF
 N9iy7fpTWqQIIEFQJIif7yE24LuqruAdavo7i7f42fNbv7MaZnbdPYRi7+LWckNSSWdoq0JttS
 UmQe2OJtCPCunj54Njy+bmLx6Ui4SNithHMiC0RQHtnDNIK0T+Ign/+nXRGDO4bg1ZTUZoVYn4
 RVLSNmBlhr0Gxr72vVgg9IuU2Qhkhqxw7bCpXuT/INE3fNnoeQOkBAAA=
X-Change-ID: 20260729-mptcp-mib-inval-opt-ac1605020170
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>, Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2427; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=U8JwkFJnH3uKVFrqCnVMInDHsCMqZ4qtOlfwo4qkVTo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVNy+Vbza9ZMw/+8vu+X9vffpRF6644UOeXaSrhfarg
 7uNv17b1lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjAR022MDGvrJBaYhF3aNO20
 U0uAnIK4tPi5jIRrE469PyuQtm7rVnuGf4obsv1C6m8qZu5lzp8q2/L68cw/u2/LH1jR7/qX+9H
 fq+wA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are a few improvements linked to the parsing of the MPTCP options:

- Patch 1: Move the only non-suboptions from the 'suboptions' field.

- Patch 2: Track invalid suboptions: unexpected suboptions combinations
  or invalid sizes.

- Patch 3: drop any previously parsed suboptions in case of invalidity.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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

