Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503537;
	b=tFPKxQdEeugnkptd2Rxok9QzbsIC3Y023yNuLLhnEVjhfWuQ6h6ZwNjwnHU29eWQ3WGL
	 OnDChC/xe+05JBzEdjdj06YyT/N7qMJ7QnWtDyYSRUDfNsdvMNN5YBGC32LLZE6i+ZstT
	 903P1sgJyTHHU6rItBnVdff6ZWTU/SYtOfVM5vNGykOv4ded73bL/svR62i8NXDtFMlk5
	 uEvsS4gFZ4JUI80viE1zzL4mDBS9x1NcB02yYsBgyr0M/tXjiC9CvnXCYej3rDblogo6P
	 25SEs5lJPLVRrOj2T0JdJewXCkvtVOQBu/tkTYHaRA4/X7SVOgaUHV/032XhZZWVKyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503537;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/zEPXeZh+rXL7Up10CQJjjaRxhxNXon3zG9TcxPbmow=;
	b=PISkwVbfeFsLyK7+E6n7dslSXoL3zf6ysXNTWlnlAJVLhHcNeAfdRS/Z2QrGYzXmBWJG
	 kRdEd2udGLaZl3kbcFUzhQdHrfKRTYT5cuLy8UW30P1NXSOeoOr79Jbk0NbEfC6nEfffH
	 Fp+2GtTEbrAFVntEjW3uqFTMxmlzBvmQCEGgSdo8wxlH6rdkUwKT0ojjyDSymPhnrsST6
	 QkT6rB+tTq0Y7zOAdUWMr8bMOwN4uydMJV9JpUt/yAjeGctGKNuui9CwaUNkc3ItVVZlx
	 7/LcPYNEAQiRLnevxUlMrTzAWhpJa05DcTQi+vxq4Gs6Fi7bmZPHSTj3CRV8DYPTMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpIJuTI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC93606A32C
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 10:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bpIJuTI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFDD91F00936;
	Thu, 17 Dec 2026 10:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503536;
	bh=/zEPXeZh+rXL7Up10CQJjjaRxhxNXon3zG9TcxPbmow=;
	h=From:Subject:Date:To:Cc;
	b=bpIJuTI+GdUwZCgomjOZcviQzwMWd60pR/VaGGhr9k+HpaoKFwTl+CdZUxpFjn+Sd
	 BG7OM0yXkYnqY6yiZ/4MVU8b59caBq89xgbLX4PZgDOy7M9rSwIX8RkwPgbtkpVALl
	 sD4uQSwzteGuWinjNnzUkljVPKlySsuh3gX1Ik7s7M7+D/oqmEU0R3JAYtZIrNgeC6
	 YxltFTJt7Qse+DVJfH0cHhEhHLOOj+zcc9H9Zd73PKcH49Sgna/zYZZ53GyuTWCHRf
	 xPmJCxc1U85k7xTzjh99qKsc30Fa8B38ySy5eB+KwFZLMNyRrQZqU9CwXeUmN/Nczh
	 IJulNgEiOhI7A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v5 0/3] mptcp: options: MIB for invalid & drop
 suboptions
Date: Thu, 17 Dec 2026 11:32:05 +0100
Message-Id: <20261217-mptcp-mib-inval-opt-v5-0-5a1cec2f9c9c@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XPTW7DIBAF4KtErEs1DGDHXfUeVRYYJgltgi2gK
 FHkuxc7Un8Udzli3veGG0sUPSX2srmxSMUnP4Q66KcNs0cTDsS9qzNDwAZa7Ph5zHbkZ99zH4o
 58WHM3FjRgAYE0QKryTHS3l8W9Y3dA4Eume3ub+mzfyebZ3bePvqUh3hdTihiySxtHcjVtiI48
 K0yWkurNfbN6wfFQKfnIR6WioK/EbWOYEVMiwDSWaVQPyDyGxHwz7+LrIjC7V6hkbpp1QOifhA
 Ueh1RM0JOgiDXO9f9QaZp+gLPI3CrpAEAAA==
X-Change-ID: 20260729-mptcp-mib-inval-opt-ac1605020170
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Gang Yan <yangang@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1993; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=pxlaJ1S2Sx9xs1m1+wHCEKeAY1xk6dWDM2LIy9Sl+fA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVd+nK6Hw88vXebDFrbu+D03QYs+M0z3AVz5I4qs+ZY
 pojWGPYUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJFZjxkZlkU1e/neXq78tipE
 4/YF9ucHNSTkMt47Sn9/9eXzpV4TdkaGzZy7XMPv+TZKzss6l1Qinnr//+/jlzclJjzx1Vvcf3Q
 2JwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are a few improvements linked to the parsing of the MPTCP options:

- Patch 1: Move the only non-suboptions from the 'suboptions' field.

- Patch 2: Track invalid suboptions: unexpected suboptions combinations
  or invalid sizes.

- Patch 3: drop any previously parsed suboptions in case of invalidity.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
 net/mptcp/options.c  | 121 +++++++++++++++++++++++++++++----------------------
 net/mptcp/protocol.c |   2 +-
 net/mptcp/protocol.h |   8 ++--
 net/mptcp/subflow.c  |  12 ++---
 6 files changed, 80 insertions(+), 65 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260729-mptcp-mib-inval-opt-ac1605020170

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

