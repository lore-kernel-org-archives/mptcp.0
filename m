Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358088;
	b=vW4PBUdkMMwnFOcBWc4/ruIm1Bv5FoCL3NoPSySguUQ3XOQ13faTH5MeZPNPHYIMDI6C
	 GrAzoYi3Yd+6+pBwu8vA3KPtNmQOdhc3cvjtvdoN1X+XA7009NnVnx4jnHcefLaB9hpL2
	 iG5ZfIOVXdVz+rxKlT9lhXeA/NMthNRcuAb0brt76uoMT02wMBCWTOqSSlNDhTeeDHHlq
	 Z4mcy0ERZp+Y7PDjIOhRMZsVHGrX523852JKMiTse9zG3grvvbmjt6tgk/8APTcr3DUhk
	 TRAaaGbWA7vYCSka6zae73WM4Y2fbzT3W7fqnXbYG1r9wUm1vohClykdSuOCfLYbMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358088;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Rq3zDjxFk0krp3oT84TC6EDSfEFWHuth3myUNPYJcGk=;
	b=lnrRNJ8GsiKBZEy+2JgslVgpOSSImCVb7q3CHkCtDsTqlRqk72SgwyK7v0freh8haQDf
	 EspPVw8PlTFqAJiIqcR5sWz92fCDKdhIHewNmj6oVI5ebt6kq/1BidQL4+c9w/XhJBFsG
	 B70MH7TWTwp26M3HSCoVmeSTFso19EII5vV0BmkEBJRJ6BrJuXVFW5sP/Cqe/h8V0ac0x
	 jPbThFrwsj+Rzu/9BARNbjL4TDHktqSuHzUBQSCwnjISbrztLYezPVyAUlQfqehn3eP1r
	 grDXGKmoqIBNjUtwMvyMQt1dmj1hnkl3Uifef4kT0RmLCxljinMmHivXdbrCKxo6cNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvIgIJq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7834D606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvIgIJq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984011F01566;
	Tue, 15 Dec 2026 18:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358088;
	bh=Rq3zDjxFk0krp3oT84TC6EDSfEFWHuth3myUNPYJcGk=;
	h=From:Subject:Date:To:Cc;
	b=BvIgIJq1nMPXJkjzCPkc1RtXHfJ8OyWQcMG+AWRB6Sv0Ogk9UYkLd0sT9YtnNDHhq
	 449ju8Xn4wWNQaqqJUx4YLSNfJiIXboC2jNJC0Shjlm5NSTlfq3kaxEvqA4UMTcmZz
	 LvQ1C+V5eHqY/E7tu1Rspn3KrwVRYNOOtayeyQHRwbgJIjz/luCNwZ+VE2tK/j+2Wt
	 M+V8SIWQsGin0n42hPJ0/0Ixi67T5lT9khTMAQT0dmtKDQL+XML/TwXQsH5SJqyJCv
	 d9bhuYpuoRvoJg1ZlMsNCPhRaNipczvLpgn1m7jNSP82YPbw2MnjnAsgpEU89gaOWN
	 AoG2qf9tmKjaQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v3 0/5] mptcp: reset fully_estab after fallback
 & reject MPJ earlier
Date: Tue, 15 Dec 2026 19:07:56 +0100
Message-Id: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOzQ6CMBCEX4X0bE1/CFhPvofxgO0WilhIWwmE8
 O6Wkph4MN52sjPfzII8OAMenbMFORiNN72Ngh8yJJvK1oCNihoxwgpyojl+DkEO2IGHEO8WQ+W
 6GSspS5UrwZQWKGYHB9pMiXtFe8TCFNBt//nXvQUZNvDmbowPvZvTiJGmzJ++kWKCuax4dGmRl
 /nlAc5Cd+xdnUpG9sFQwskvDIsYQTSlggvGCv6FWdf1Ddb+FEIgAQAA
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=bdJWgIc8ky8s/K8oOw8bjWhB+qjpInZ7UVud3CcFn6s=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIVm1gmWESq/W1TnettfPfjquVz/x+/s+bDBc5lpQ1Lf
 nx657trU0cpC4MYF4OsmCKLdFtk/sznVbwlXn4WMHNYmUCGMHBxCsBEHhxlZFirqqow/+v5+4Ln
 1MrE1BsuWDN9j7KtjD57eOLzpzPfh69h+GdXENbibm9eufvzAr5nLkbS317/FxZY4li5pG1L3xe
 hFFYA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus two
refactoring patches.

Maybe the first patch should be backported? Eventually the second
and fourth ones if we find related issues? (That's why I put the
refactoring patches after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
Matthieu Baerts (NGI0) (5):
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   1 +
 net/mptcp/pm_kernel.c                           |  16 +-
 net/mptcp/protocol.c                            |   1 +
 net/mptcp/subflow.c                             | 211 +++++++++++++-----------
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  43 ++++-
 6 files changed, 163 insertions(+), 110 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

