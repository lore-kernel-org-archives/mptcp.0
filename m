Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877425;
	b=M1gViDIPOT19VSu6zg8W8pSnWkdalnHB5pFjaTMlTgoSLyV43cOpTLEVS+2UV35MxVxz
	 uYxEppUeVCzC0SjRE7RZ/02qQmkt1TS1EvPo3gXTBYBDHJ3UKNjDyFM/ZV5OkqTolWga0
	 LWqCohxJRh4UXMc7SCeKcZMxJGGDlG3X2DkclI1gPavy5PMjXXsUm99JtUFNwkDPdHKM/
	 f757plM7MEm5kFfkXkS3vxEDJSWXkH5QtdT0J6C/kMY3t/HETIZ5OCPnAQe/JjALmVE55
	 7yKC0W2HX/hLMqlFEloHO6h4woQ/arSL3LOORoZ19d485Lxj9/Sv0LFoaHXXcvTow1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877425;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pki+UT0wgoHb3HgPTpKRfcUS0GlAyOhK3vHZVqvBqAM=;
	b=0btK8IaaaIyon+v+PBrjkvjVqWBB3QtKtNbbsBMAsEjUnxyiWf78g3kWU0y0BZyWB81z
	 UONt2lIpqQW57O3GqmsSaZ8pYXvHZJvb1DwK/MF20nitMCtzOh6SAzghf56sC4CNhGQ6g
	 yrkAqcDbwsuxNOEWPnEQyzTPB5+QbyD6ZcCSIU0Mc2PPd9WBrOvr0QsiGuNAvtrJXQX7y
	 XxWy8+77zh8hc7S6bSh7656hqXpw1IYC7Yjcu3flH36b75YBBkOvqGDB1Luw2Rb/x4ABr
	 7AUNW0rcTfDPgBG58pu0T87WkJ8vlfYHL8Iu30r2omwkjmcgXt+OcmFr6+iMxz0sqgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMJd1Gzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9669C606B853
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 18:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMJd1Gzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70D621F000D9;
	Mon, 21 Dec 2026 18:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877425;
	bh=pki+UT0wgoHb3HgPTpKRfcUS0GlAyOhK3vHZVqvBqAM=;
	h=From:Subject:Date:To:Cc;
	b=WMJd1Gzxg6auPg2x6dg1/oqf2fwzK8vaYzKI0LhGv5lkbBXfskqHA+rduducWFbmD
	 V92R9esgn/8Qw8gdoSMg210CtDNsShDfpwkgD/2wcLWGd0qBCoc6a6Lx+yblhMvq/x
	 FgRLBzXzRGetmmGHn9Ruxysdksf+TLySrz7T4Dnb64QhtgZVYiDsMsnXk6//Y6A6yi
	 AbgVeTDw14Wsn4tGQy5wIGaaxDi+1kPrsmtqOtogm5rmYzwAykwI2/2wFwxO86T6/A
	 6TUT2y8VGSH7wSc2RN9ehCwk53pUw484s59QlPMfTXFn2foBOpK7RsFclA6ipNFDb+
	 gZEsol7KdylaQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net mptcp-next v6 0/8] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Date: Mon, 21 Dec 2026 19:23:28 +0100
Message-Id: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XPwW7DIAwG4FepOI8JDIGy095j2iExpqXrkgiyq
 FWVdx9Npa1VFPVmy/4/w4VlSpEye9tcWKIx5ti1pTEvG4b7ut0Rj770DAQYsZWaf/cD9jxRpqH
 UB051Op65R7Reewc+OFayfaIQT7P7wW6Rlk4D+7zN8k9zIByu8HV7H/PQpfP8iFHOmSf3RskFV
 1irshWctvr9i1JLx9cu7eYjI/wxUiixxkBhnAhSOuUAjFow6p8BWa0xqjCVbLAxFgltWDD6nrF
 rjC5MLa0k4xGagAumumNg9VNVYTAQOCO3vgZ4YKZp+gV/wYwZ9QEAAA==
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4445; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Ao0fb+d1p9IJRGCdhgEjQfGPntMaM6d4Ck0w7UBWUL0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI181b9XqCzSNglNHKF6I/t4m4f9ze96dFdy1TvGFWQ9
 siRI12no5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIpzAx/Je+/mbOO30DDe7Oc
 iGEE44FjCwrnqmlVWJprzVXf8lKUh+F/jBiv+JpNdSwL+FSS7lnPuKPwRUXZZR2H682HnbVJEjn
 sAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus two
refactoring patches.

Patch 1 is a fix for -net, for an issue found while reviewing patch 6:
endpoints could be marked as used when receiving an ADD_ADDR out of
order, before being fully established. A fix for v6.18.

Patch 7 is a fix for a race found while reviewing patch 6, and based on
it: when a socket is disconnected while an endpoint is being removed, an
RM_ADDR could be sent with the next connection. A non-urgent fix for
v5.17.

Maybe the second patch should be backported? Eventually the third,
fourth and sixth ones if we find related issues? (That's why I put the
refactoring patches after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
Matthieu Baerts (NGI0) (8):
      [mptcp-net] mptcp: pm: kernel: no endp used before fully estab
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: no RM_ADDR after a disconnect
      mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   3 +-
 net/mptcp/pm_kernel.c                           |  31 +++-
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/subflow.c                             | 212 +++++++++++++-----------
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  44 ++++-
 6 files changed, 181 insertions(+), 113 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

