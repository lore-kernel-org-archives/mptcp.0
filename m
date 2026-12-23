Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023982;
	b=WtflPFUUwgpP4MqiCY+xUfK1GfiFkDFSOLCdg/UUzQc4wn1k02OnJk8CnYoL+VGDivFz
	 povZgJqy1E/WskMEzAZjpFQMWg36y/eo4YYJ4OOX7Efa0q0nXk0y8oIVXHj/D9HCdsW3h
	 R41AAU1Ql1olJlDuEX7dV038Qz8ZMu7KnkgWk/zmrONhJToHaTsjAsErNAMcmoexnk2+C
	 LCw/lv1lpRF5og/mHag7jDxmizCR2OJ33XlU2Mz6wJrhOn6nNTSIqWS+eMVlwvb7cs5Qq
	 SfLMjrwRWG5GvOI84NtmAK88VJSImC59Bul1FAOt4b0awGh2dNUd0ChdZ+PIIRN2cCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023982;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nfMJX1OZh5BdPCOaUeC6Fknv2KMNkWVUBK4tfG6yH5U=;
	b=fSPPrQEAZ+3JusJGXxfrMD8HZ7mtXCzQHTj7Bk+/c/h5CCO10+dvIIBjogTGRrib6RST
	 DvlYwGjJFzO4/kCFXfjl04MKaC4gtVWl6mwY6DXjpUP9bq9+5C7jTPvc5F0OiWeR8KP/l
	 8bsvhUWq/814Px4kTxnocDRIy0iC1zAH1vNlOJ6cf4rA0mOF122y6yMYJsqTSAG2+MK1K
	 S6rgWAUjWkyLxzHe3RAVISok1nt+JHAu8gMlhwsiKhQCpC8Djp3VIZbdDL57eV5i1JZ7p
	 YRXWMTKsx5lQ4ew77lConJ8jBpkm3tc2Pg2aIbPuzRGA8zCElvumiktbUxNRgPjPetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7HJOfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DD5606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7HJOfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531521F000D9;
	Wed, 23 Dec 2026 11:06:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023982;
	bh=nfMJX1OZh5BdPCOaUeC6Fknv2KMNkWVUBK4tfG6yH5U=;
	h=From:Subject:Date:To:Cc;
	b=JJ7HJOfXd0SMjMQiUjAxTTF3rpU+2ASDxJHjuATvXtRg087ASRX0cFd8fjrsvUJCK
	 Kqxz7KXS+Xh6FkNxy7KDf1FJRMO4bpY/fkPiiav8l6ff/EeuA7gtAZj2gs+NSW7zo9
	 XE3DZb2MgkBv4NCKMzrp2HyBm68217F+X17KE/uzQhnd01yf0CXXA2+QSfl1cHZnQz
	 ZzrPJrTGeqq4w001nZ1/1pHvpErh+Gka7tgaXCcGuD543h+aBQFdZVKAh0lSxoKHZG
	 jWshYn9UhldCTodxgAS4YlB2IM13l0C5UXC8Ff04jhjNVajin0MotHq/5mITC8LDuL
	 5Oob/hy580qqw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net mptcp-next v7 0/9] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Date: Wed, 23 Dec 2026 12:05:20 +0100
Message-Id: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAPaqK2sC/4XPwW7DIAwG4FepOI8JGwJhp73HtAMB06brkgiyq
 FXVdx9NpS1TFO1my/4/w5VlSi1l9rK7skRTm9u+K4152jF/cN2eeBtKz1CgFjUo/jmMfuCJMo2
 lPnJy6XThwXsTVLAYomUlOySK7Xl239gj0tF5ZO+PWf5qjuTHO3zfPrR57NNlfsQEc+afexNww
 aV3smxFq4x6/aDU0em5T/v5yIQ/DAgpthgsjBURwEqLqOWKkb8MQrXFyMJU0PhGG0/exBWjloz
 ZYlRhHBggHTw20a+YasHg5qeqwvhIaDXUwSGuGL1kYIvRhQlOCVWpOtQEf5jb7fYNDPuptjwCA
 AA=
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5350; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=IOCmlFDj3FNeE7oecp3tcaljvfXu4Pi6c4MSRW5JfhQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V6umGX7PM8kXmOvmtU/0wIlAgUKtIt2Pt9+xGUpe2
 BZUmCbQUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJGYRYwMH4xDy7bxbEq8vWvr
 N+l5v5n29AtrfSp2e2kgniwtJ6wdwMjwivnL8935y98xNfzqzQtu196UtIP3yNa5Ug/z2vSjfx/
 gBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus two
refactoring patches.

Patch 1 is a fix for -net, for an issue found while reviewing patch 7:
endpoints could be marked as used when receiving an ADD_ADDR out of
order, before being fully established. A fix for v6.18.

Patch 2 is a fix for an issue found while reviewing patch 7: the
retransmission timer of a pending ADD_ADDR was not stopped after a
fallback. A non-urgent fix for v5.18.

Patch 8 is a fix for a race found while reviewing patch 7, and based on
it: when a socket is disconnected while an endpoint is being removed, an
RM_ADDR could be sent with the next connection. A non-urgent fix for
v5.17.

Maybe the third patch should be backported? Eventually the fourth, fifth
and seventh ones if we find related issues? (That's why I put the
refactoring patches after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v7:
- Patch 1: still look at the endpoint linked to the initial subflow,
  e.g. to send an MP_PRIO. (Clashiko)
- Patch 2: new, for an issue spotted by Clashiko: the ADD_ADDR timer not
  stopped after a fallback.
- Patch 7: commit message: the ADD_ADDR timer is now stopped by patch 2,
  and a note about the memory barrier. (Clashiko)
- Patch 8: also skip the next connection if it is already established.
  (Clashiko)
- Link to v6: https://patch.msgid.link/20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org

Changes in v6:
- Patch 1: also skip half-closed connections. (Clashiko)
- Patch 2: notes for the other comments. (Clashiko, Sashiko)
- Patch 6: commit message: why the lockless check, without memory
  barrier, is OK. (Clashiko)
- Patch 7: new, for an issue spotted by Sashiko: an RM_ADDR sent with
  the next connection after a disconnect.
- Link to v5: https://patch.msgid.link/20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org

Changes in v5:
- Patch 1: new, for -net, for an issue spotted by Clashiko: endpoints
  marked as used when an ADD_ADDR is received before being fully
  established.
- Patch 3: commit message and MIB description: MPJoinRejected is now
  only used after the SYN+ACK. (Clashiko)
- Patch 6: commit message: no endpoints marked as used before being
  fully established, the ID 0 removal is not done later, and the
  pending ADD_ADDR after a fallback (Clashiko). Also mention that the
  connection is no longer closed when removing the ID 0 endpoint after
  a fallback.
- Link to v4: https://patch.msgid.link/20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org

Changes in v4:
- Patch 1: commit msg: the visible effects, and updated comments.
  (Clashiko)
- Patch 2: the selftests are now in patch 3 (Geliang), and comments: the
  checks done later, and the not fully established case. (Clashiko)
- Patch 3: new, split from patch 2 (Geliang), and only tolerate joins
  rejected after the SYN+ACK when other joins are accepted, the only
  racy case. (Sashiko)
- Patch 5: mention the ID 0 endpoint removal case (Paolo), and a note
  for the other comments from Sashiko and Clashiko.
- Link to v3: https://patch.msgid.link/20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org

Changes in v3:
- Patch 2: selftests: support joins rejected after the SYN+ACK, the
  early check being racy (Clashiko), and mention the not fully
  established case (Sashiko).
- Patch 3: keep the original order of the checks. (Clashiko)
- Patch 4: no longer change the check when adding endpoints, and reword
  the commit message. (Clashiko)
- Link to v2: https://patch.msgid.link/20261030-mptcp-reset-mpj-early-v2-0-90f119392263@kernel.org

Changes in v2:
- patch 2: why the new racy check is OK, +ed, support old kernels & synC
- patch 3: new
- patch 4: safer approach
- patch 5: new
- Link to v1: https://patch.msgid.link/20260814-mptcp-reset-mpj-early-v1-0-3ca3260f9474@kernel.org

---
Matthieu Baerts (NGI0) (9):
      [mptcp-net] mptcp: pm: kernel: no endp used before fully estab
      mptcp: pm: stop ADD_ADDR rtx after a fallback
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: no RM_ADDR after a disconnect
      mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   3 +-
 net/mptcp/pm.c                                  |   4 +-
 net/mptcp/pm_kernel.c                           |  39 ++++-
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/subflow.c                             | 212 +++++++++++++-----------
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  44 ++++-
 7 files changed, 192 insertions(+), 114 deletions(-)
---
base-commit: 59e1d5c9839e76f33237f27698ce94041fbb9341
base-tree: https://github.com/multipath-tcp/mptcp_net-next.git t/upstream
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

