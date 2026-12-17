Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505720;
	b=SgzDtC6h2/ZSO6YgfFBbSeBpdc4qdJOPh4JDAouzLUodI/k0kZrQcHCrrsTrorLhJfsc
	 Uhd0tHkZ6RDgpAOdRDcQgefUHqE4VMrLNbwZwf4lLmNRawlX/Sq+REljvchmAIs6A6NKs
	 IRoiovCaEeHUI2s1PW+7h3UZ4psi4IP23iqOtyf60eKoNFUMqpyxmNaKpFFOkT1GLuBR5
	 ITUySMY1aHY0xt+4dDAXzm0UdF0zQBpVmA5JGkFpg+E0LtKAnMtpZlEhFo4viOcu+ZoQV
	 S0eAt1BwlVvt1er3eSVnA9F0Nv3e/eCvBqq1t00xfiOpcIg2tSNuS82VFuw6FmFT+nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505720;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CHhIxO1jjO/K5X91CXhXFyKAvTexpjlFuZEyemizv30=;
	b=ag3nDLhIjFPG+yO5us9j5Nk74lr0g5+zOz+DyB3pkiQ8QgM8/AMdQKGvjbL6X9PFyR5x
	 VmKi157m4d2w+yJn4YLymIGe/0z/en3CTMHYE3jZ7xvJn8SWND6QRQx1p7dfmiijIUHLv
	 JXc3Va98tv8iEv0QAkTfOAEY+kOwC99JxwuPxGCGt4ULe2Fw+EfflWTEFg6fYMmu+gph7
	 1JnJO7Snc2vJ1oszKrJf+XSjTsT5O6+xb77Kjg2bU5/wCTMloVuX0z6i4tSk2HFzE1gtx
	 p+OS+14XgYEOCu1NG2s0xIEzPVHFDV4CqDeYp/XY1NI+9XWuByDi5EHpUmJASQO9XEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMIPmWUU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A2D606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMIPmWUU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5829B1F00936;
	Thu, 17 Dec 2026 11:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505720;
	bh=CHhIxO1jjO/K5X91CXhXFyKAvTexpjlFuZEyemizv30=;
	h=From:Subject:Date:To:Cc;
	b=AMIPmWUUhPivpUM94wKJKkbmWD9wPUvzaeKLB1hJwjUEeCNYwAkQO/L0tIeE6GSAq
	 CoVATats4qF/93mhQ9I9BTmUTy4mGktn5+H5lsz34xJf8kuqop2k2/+9izJhdM21hx
	 aOksdjeQqVi8lTLRd+3d49VxFhtP7Y6eg7WoIf7DxtanVrTIQ9LQZU9zi3MeqfASPO
	 GYC8n0OpaVtR5QMnOgdDJQqFACNbuhNR2IzhD+ocFCrl0aHg7ArPdw1oOK68wM1IqR
	 A87sdH3wnsJRQZ1GkAVd1zNfh+15ZtfggLTWpXXC2qIMg5IeZfbGoafAIAVIcAI4Jw
	 hJj4bdkKS8BWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Subject: [PATCH mptcp-next v4 0/6] mptcp: reset fully_estab after fallback
 & reject MPJ earlier
Date: Thu, 17 Dec 2026 12:08:24 +0100
Message-Id: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOzQ6CMAwH8FcxOzuzL8F58j2MB+g6HSqQbRKN4
 d0dkGiMId7atP9f+yQBvcNAtosn8di54Jo6NWq5IHAq6iNSZ1JPBBMZ23BFr22ElnoMGFNdUSz
 85UENQG6U0cJYTVK29WjdfXT3ZIrUeI/kMM3CrawQ4gAP2ycXYuMf4xMdHzN/7nWcMiqhkGnLa
 pWr3Rl9jZdV44/jkU68Gc4km2NEYjSznGuphcjkDyM/jODrOUYmZs1LKLMcEHL7xfR9/wKVubF
 1ZwEAAA==
X-Change-ID: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2762; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=cGl91TKBgxpBp+E2JtP6HUHthBTgnn3bYVEFxQlAeEE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVD21KkQ3O0ThYfPb7t6iNN709o8015lsY3Z/Tw87w1
 2ZzcMHHjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIncdWdkuFK/YP8S5SR/ubcl
 ibE/rp3f5HZgainr/3ueS84onbvE18nwz8LPtFBOQujxCq6KNfJqj3zVz5Y/vTqnj8mCk20zp1M
 fIwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Bailing out early when we can: reset the fully established when a
fallback is done, then reject the MPJ earlier, and finally stop
processing connections early with the in-kernel PM. Plus two
refactoring patches.

Maybe the first patch should be backported? Eventually the second,
third and fifth ones if we find related issues? (That's why I put the
refactoring patches after.)

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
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
Matthieu Baerts (NGI0) (6):
      mptcp: no longer fully_established after a fallback
      mptcp: reject MP_JOIN earlier
      selftests: mptcp: join: adapt to MPJ rejected earlier
      mptcp: subflow: split subflow_check_req()
      mptcp: pm: kernel: skip not fully established msk
      mptcp: pm: kernel: avoid mptcp_pm_is_userspace checks

 net/mptcp/mib.c                                 |   1 +
 net/mptcp/mib.h                                 |   1 +
 net/mptcp/pm_kernel.c                           |  16 +-
 net/mptcp/protocol.c                            |   3 +-
 net/mptcp/subflow.c                             | 212 +++++++++++++-----------
 tools/testing/selftests/net/mptcp/mptcp_join.sh |  44 ++++-
 6 files changed, 165 insertions(+), 112 deletions(-)
---
base-commit: df3733e1447184a403527cdca076d380193536c1
change-id: 20260814-mptcp-reset-mpj-early-dcc7d4d92df9

Best regards,
--  
Matthieu Baerts (NGI0) <matttbe@kernel.org>

