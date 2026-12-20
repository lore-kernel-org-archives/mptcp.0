Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764607;
	b=KINP6h+Pfi3LR0F8CcjczWjdRnMCW12nkOiY8WYI0xb9Y3XvlJRq0KSt1Hu2LchGf29b
	 pejDBl9UbGofNosbGLjj8BKqd7/M1un+pJd3RVK19UxSrGZ71s663KwFZeD9Eny1KmbRA
	 MUB/E3cmvTkHTA/dvR43Vegp+fVFbpZxgRob/WTA/0r1FRNEaEinhbsf05uctQI25hNcl
	 n85AkvKWuGElHj5OjxSpTRnmBJsZsArcIDTPnUQUMyPR9B9vc4G8RpuxsNnzM2Y96mwMr
	 6ZFQq0ICpZxfmZ+HgjynmPjPcAMGCiR1vQPq+qo9DYgxYlIlFMfubao06J+gEF4Os6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764607;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YKW5eilflxi28eRjFvyMCj5JAtQahc/y5vzBmuCvjFY=;
	b=abU3ibm0UCBfktkybuBN//YrJF9jD/T/1jYtNquLwaKRAPCngxLUC5ETLFPQkUywIVWM
	 IwJ8yXnVBAVuEqruqI/PfUdiDdH5jDYX6JWBtnbTk9XhxkkstMQ8zETGT5BFyx5/p7NTJ
	 g6u+VNbVQoqdkUKGmk6pWNGwYjAff27OVCJaNYcJFcMda/kjU2bqlzuYoVnsQ93ARujqn
	 JyzWTJyEkPCKcelsx91u3xsOEcYbZcCTA2gkFYDHLMz1rH8DUVeQn/OM4si2sIYXt1laM
	 z/AgjX+raEmy6Yr8u3iBgU0ClZzODkapbE8FxHMbFNLuKFDQbVYZWtreCpIWLkUguYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzGrE28h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F1606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzGrE28h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E4EB1F000D9;
	Sun, 20 Dec 2026 11:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764607;
	bh=YKW5eilflxi28eRjFvyMCj5JAtQahc/y5vzBmuCvjFY=;
	h=From:Subject:Date:To:Cc;
	b=hzGrE28hsvQIszIlF5O03E06itqTPhRiQsYq6uQSyKDqfsnXjwSVDSAxDPiG7agZE
	 QDHCv8MSjVgG/qIXO9LQDCY5BtRWta421+Z8wkfbOOBIHf3hDIyvTjix7+AQRSL67H
	 RpNz8mlNHplonIT+40KsMqGEksR3DKvuKFeguN3cPKhqZoyhVwn03N3yq5PhoRthO+
	 tB2PMk51NdXP1/tkgj7v8OvRZsFsolnG4h71cxgSwle8zgGqsVXzHu6WYcfsBoVFVX
	 miRWFIlSXoyUT09vWJ2gwOp/v3qEHG2Upm/vZGAACxmLSCn0BWLTzWNGIFMdTtV91j
	 4anvXcmA9/WqA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-net mptcp-next v5 0/7] mptcp: reset fully_estab after
 fallback & reject MPJ earlier
Date: Sun, 20 Dec 2026 12:02:07 +0100
Message-Id: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOwW7CMAwG4FdBOS9TnKQN2WnvMXFoHQfCWFslo
 QKhvvtCkWATqrjZsv/PvrBEMVBiH6sLizSGFPquNNXbiuGu6bbEgys9k0LWYg2a/wwZBx4pUS7
 1nlMTD2fuEI3TzkrnLSvZIZIPp9n9YrdIR6fMNrdZOrZ7wnyFr9u7kHIfz/MTI8yZF/dG4IIrb
 FTZ8lYb/flNsaPDex+385FR3hkQSiwxsjBWeACrrJS1emLUg5FQLTGqMBW02NYGCY1/YvRfxiw
 xujANGKDaoWw9/mOmafoFxy+4IK4BAAA=
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3712; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=wI8b+X90i1aNZzvlGNnXMtez7sxhCYusU4IY0GUXFFM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLLVt/74+evWhbIg+wjDoBSWvhmHJ2ZeP51lvdJWvqflj
 XVkrMz0jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgInYrGRkmLYlumNKi41d/1yl
 jAMpL00dd0Z/ear3auVRX//+UzH5cowMy5NNGfimXtn13kf8/J/dtd81I91nMxSz22+O4NjoZln
 CCwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus two
refactoring patches.

Patch 1 is a fix for -net, for an issue found while reviewing patch 6:
endpoints could be marked as used when receiving an ADD_ADDR out of
order, before being fully established. A fix for v6.18.

Maybe the second patch should be backported? Eventually the third,
fourth and sixth ones if we find related issues? (That's why I put the
refactoring patches after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
Matthieu Baerts (NGI0) (7):
      [mptcp-net] mptcp: pm: kernel: no endp used before fully estab
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   3 +-
 net/mptcp/pm_kernel.c                           |  21 ++-
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/subflow.c                             | 212 +++++++++++++-----------
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  44 ++++-
 6 files changed, 171 insertions(+), 113 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

