Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656599;
	b=OfmsIzrv5/et5jNVPBQ8c3Jeyi9bK6AYcvr8MVKCy7pCkogYbjXhrutGyGY9x1OCMXPj
	 49+xxadD8jVZxSt4JY3jdQ3/A/TMS6x0v2C10FU9lbHdUliwZ6qP8wAajI/6OwvQO7p/e
	 TyUJOgZwnMUszSHjUfF5GGWgC/OpHNtf2jGsUli5vR0/liyOwhiWARG1Fan1j175W+PtM
	 gyYcsKWW7B0pxnKGocSzkTL+oo4h/W0si5WHtwfHLnH39AZ8S03MA7ZR3ndyqrL22tNfP
	 phUr+ASWmvcXZlHtdtzd/Q9tlGiiUgmXlycNyZlIZs5wt8LBak7035IsJmCthIND6Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656599;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2pPrf9/B4IQ2R4R4v2F6460cqW7jPbvJMOs15izRaIM=;
	b=IhqDykUD4m4xGYsM/Id6CKI2qOovnWQQok1ygnGUafQ6C++bbyzVdYSf8j6L0pfXpr8Y
	 fnVvIiVb/uB1ZX0N+3YseKJHYHzwC7VApE3dSFxc6tio35mtVrIpKx9CGLaspVbSlcjv9
	 L3r8GeUZMcbUFpCR3d94S/blKOiDH9gqz3C9lpeHvq6fV6damwDp2L2yXP6jrb1r75/GH
	 Ecl+/tTv62nRVKef/3MPwezf1fBBZ82BpzcGdneNnl0c+rG3bPfulnf1SC96+hUrvRtj1
	 bMliga9R5szdmyrIbH0e62JDS98hlhibNxkaZA2ldjSYpnjCc6WQiL5daDq059+Ej/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN5IwK7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D3D606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN5IwK7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FDA61F000E8;
	Wed, 30 Dec 2026 18:49:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656598;
	bh=2pPrf9/B4IQ2R4R4v2F6460cqW7jPbvJMOs15izRaIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BN5IwK7f+nZlr+MEeBV3Hu1BpTrrsJsBb8oO7B7eMLJ5SxVKZvGR3GfxIZDfBHWMp
	 K31Bbn7BtcB9vqWo90k8pL5kIdMp0p66H+yChD3d2jr6VsCZFifQcKddEq3nzZ9qZo
	 S8FudYwJylHBtTVt2JGKDE4y8gOvbVJGnkL1EbztnNgXtOoVgqqXuK/SYhtlhaBlPR
	 Dm8FuQrIGWX/SfUk542A6OvMBrwGne1VzMIcRG0HLImg9dH/wjrsKEmOmo2FXoo9qi
	 WybFRfesGlnybTVUdeD4SR5AQ2vJcqpO//qoFWZL8Og5RSGJ/a4jaCxVFuLmYsw87s
	 zZzF+dKzw1Kcg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:36 +0100
Subject: [PATCH mptcp-net v11 03/21] mptcp: pm: userspace: don't dump
 initial ID0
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-3-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1909; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=kR+0eAG9aIS4m706P3j0qF+GqIGjEd/cOn97WanTI+Y=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg9y5ktufP16fvuHIycP9FhNZp2zNkNi2fdFsE+/uT
 8u3tp1W6ShlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZhIykSG/5Whx7Tdd1nNmHUp
 +s/5PTazdQye31o+pef0ZX3RiT5af5UZGWawdl8y+HT04dk15+/rxt3i2KOrwHtARI6p0mum252
 bvMwA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created. Not to change the previous behaviour, but
also to have a similar behaviour than what is done with the in-kernel
PM, the initial ID0 address is not dumped with the rest.

All ID0 entries without a specific port are linked to the initial
address and port: they are not dumped either, even if they have been
(re-)created by the userspace daemon, e.g. with a new subflow using the
ID0, which was dumped before. Such entry can still be retrieved by
asking for the ID 0 explicitly.

Fixes: 34e74a5cf3b7 ("mptcp: implement mptcp_userspace_pm_dump_addr")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
The selftest dumping the ID0 is adapted in the next patch.
Not new, and not modified here: the Netlink specs don't mention that the
token can be used with a dump, adding it changes the generated policies.
v3:
 - use is_init_id0() helper, to check the port and not the flags
   (prev workaround, but doesn't work if modified later)
v5:
 - Moved after the patch adding the ID0 entry, for the bisection.
 - Clarify which ID0 entries are not dumped, and the "get". (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 94530719e101..4f6471e06133 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -685,7 +685,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

