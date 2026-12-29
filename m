Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586913;
	b=AQil14u3nkmgU76k/DRU1PSH4os7B3jqs/eIZvewgrX59jviLhnkBy22wJyqbP9wR4HM
	 0ycG2H79nWfpVRa3UTJdq/XiLbIijxLBb84hb1sJ0+6w7WipXuLyiUrgM0vACKKK/TfGS
	 s8FhfB2wBXKZeKjuOArYscdBP2HbU9kOGBsJVjIuCRUxS0Dl8mmD38ctxoaFutYA+XFdu
	 MwQKYA7Ipw/Ubn9VOrgDftOLLONmmxWAuXp6D+qm48Szc07YbpyINbmkgErb2gysYN167
	 E3R05N950kNfM9de8w4CJyMJDdSag3tKFcL+pd0j3aC/wSgwKE8xV/PNEU/R2qGV5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586913;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TGngaB/L89Y/tNDoCN6zd1bQ11q75uWY9K/3o6SWItE=;
	b=L8JY2eKpfRox51gZTWbQMnxPSz8JFFN4w3c8SpnN3dk+go04z4vktLSFF4dZnIWAraB5
	 PBjDbjRmo+6XZ2YqesnTQiJvGzIa5ORnpcmUyl8ZJD2VRS7Hu6GBE77EV0x76MHGOz/Up
	 IkneGERUSwl0PUagvtCM81V1i7LplRae949trwMWe+FM7BfphQhpl8KB+olM2kqrB5ETL
	 ZFc4sj03CG5HO6liM2/weqF/epGVW4MsNcoKsSPjhzgdSMRbq95mn1hUCoQIFrRb07G4u
	 DGk4LXmKX1KYNh/F3e/Ss8Bln3NFNMo6Dd9sJ9Z/eSPWhmtcW9AVUXjDY2zcPqW273Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbnurVyB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3552606A31F;
	Tue, 29 Dec 2026 23:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbnurVyB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E51F61F000D9;
	Tue, 29 Dec 2026 23:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586913;
	bh=TGngaB/L89Y/tNDoCN6zd1bQ11q75uWY9K/3o6SWItE=;
	h=From:Subject:Date:To:Cc;
	b=WbnurVyBk87aB5edt0+DUJLJDgLBt4hGuVivdDJGnbCL4Ln3n56SodhtUg4WYEWsi
	 JdwqBNCO26rmVyTWNDAZJVGDvJxsOXG4X97L6VIOtlluPEYAkZAE7FZkKFQLTddRW+
	 O1uQ++gxZhsKtpJFo/dTd97tpT074wAhK5HEqT4wrEBsXHsz28cn23LPIAEjIrhgD5
	 nt4lpSiLl+UQxaCKszm7qmObIGeCH0RgK6aVDdvzopjiHgfNrp7qZPbZnGHdx58DLw
	 DMpfnNiMeM+l8h8VzePDyym2NRe/Bl6OJKCkfiLdPBDQoLefGAeaWw6KohuyvFakjW
	 hXbDC9Sil6QiA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH net 00/11] mptcp: misc fixes for v7.5-rc1
Date: Wed, 30 Dec 2026 00:28:08 +0100
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAlCNGsC/yWM0QrCMAxFf2Xk2YDtsDJ/RXzY0lQjrJamE2Hs3
 xf18VzuOSsoV2GFS7dC5beovLKBO3RAjzHfGSUagz/64LwfMHPDuTQqOIsSJvmw4hlPWMnhmFK
 cKAwx9AyWKJV/BytcwUy4/UddpidT+4Zh23aV9j9XhQAAAA==
X-Change-ID: 20261229-net-mptcp-misc-fixes-7-5-rc1-affdbc69d63e
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Quanye Yang <quanyeyang@proton.me>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2482; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=0T3/mGJdGrSkUpbFeVQ1QS5EUauDHReQxJRoU9l+xWQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnIRv8TD3Cp9ekailu6ZOqdwpZ2fYLeeV5wzu2cW8T
 U+tvTulo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKFPAz/fUOPTMz57RPD7LVc
 TGv+njiRFHGzFVeDbrY7659KXPLXk+F/mv3K9uMMu0s3FbO5LZA0FCs3lD91ICD/vUSmd+LKMms
 GAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Here are some unrelated fixes for v7.5-rc1 (or newer):

- Patch 1: reset MP_JOIN subflows established with a crossed SYN, as the
  HMAC of the peer has never been checked. A fix for v5.7.

- Patch 2: fix corrupted data with MSG_PEEK after a partly peeked skb. A
  fix for a fix introduced in v6.18 and backported to v6.6.

- Patches 3-4: avoid a fallback, a warning, or a reset with subflows in
  the join list. Fixes for a fix introduced in v6.4, backported to v6.1.

- Patches 5-6: close the subflows from the join list, instead of leaking
  or forgetting them. Fixes for v5.17, backported to v5.15.

- Patch 7: detach the MP_JOIN subflows refused when closing the socket,
  to avoid a use-after-free. A fix for v6.19.

- Patch 8: drop the data without mapping when resetting a subflow. A fix
  for a fix introduced in v6.12 and backported to v5.10.

- Patch 9: userspace PM: keep refusing MP_JOINs when there is no daemon.
  A fix for a fix introduced in v6.4 and backported to v6.1.

- Patches 10-11: userspace PM: limit the number of accepted MP_JOINs,
  and avoid a warning after a disconnect. Fixes for v7.3.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Matthieu Baerts (NGI0) (8):
      mptcp: reset MP_JOIN subflows on simult connect
      mptcp: fix MSG_PEEK after a partly peeked skb
      mptcp: forbid fallback when queuing an MP_JOIN
      mptcp: keep mapping when flushing the join list
      mptcp: close subflows closed while in the join list
      mptcp: detach refused MP_JOIN subflows from the socket
      mptcp: don't pass unmapped data before a reset
      mptcp: pm: userspace: don't set accept_subflow

Tao Cui (3):
      mptcp: close the subflows from the join list
      mptcp: pm: bound extra_subflows admission on userspace PM
      mptcp: pm: tolerate extra_subflows reset on disconnect

 net/mptcp/options.c      |  9 ++++++
 net/mptcp/pm.c           | 14 ++++-----
 net/mptcp/pm_userspace.c |  3 +-
 net/mptcp/protocol.c     | 79 ++++++++++++++++++++++++++++++++++++------------
 net/mptcp/protocol.h     | 14 +++++++--
 net/mptcp/subflow.c      |  9 ++++++
 6 files changed, 98 insertions(+), 30 deletions(-)
---
base-commit: a786e9f71866ac875e994e166e555e1da57042c4
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/netdev/net.git main
change-id: 20261229-net-mptcp-misc-fixes-7-5-rc1-affdbc69d63e

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

