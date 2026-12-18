Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616783;
	b=42ny2E1foUFiBOf0/UdWYOpsFzSqBUi3/vZJygvUM56ZCD1WHZ0nNWeKdH1oK8ltFouI
	 mwYu3qan0QHmw7E+L1eNghNfm4taa/JcKvqeON87KwPN6AwxxBKxNXkTUefJmCrJKO/4v
	 NKbD4RT2FxDU6B/QrUR8ZMVq859bf/gXK7/RILNfOX/wG1BM+h4mF75eAv6+a9hL6qOKj
	 WePh6W8HR8dqt/aIY567i5E4Q5hqzBLnAuo/S2jYg/vUcTRFtYCS/kNT6SJZDcSc/NgdT
	 xXSCh4SabW9dHEkgb34DBnBOIKw3AKkiq2/Wdsf8GQES2ePNIspbVDTQgvbyc45i/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616783;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l6FeO4lHDjkskNwMqv0MOCnB3TXR3qPbzGCNPSWp0fU=;
	b=Ebd3ohR/Si0Hn5Qg/wa048g4WrKMpqnTfp1ivlHStofgbQjnEiV7zYSn91W9GKdCrzPY
	 OUq4rlKP+neSoqaXxJ8Mxq/XDY+vfYnn/dN96QqY8PIn3Sdjh5mxN+eUyo2kP+EpIYaz3
	 2eRKG1I01jYLqZJYUo4sCGm4XH5YxC4PFV7oYei8JDQMZD83+AEAEQWzBr0CGOrEraPgw
	 wCp2+htivSnIe00hq+v2710Cbm/UVXfHPv3atnAlb97Wnstvzig+c+N2M61i5/pI+shl+
	 vDN4q4sZ+zIcc+RkFp2QfwsC4KHD8kUoSRsoG3kdbJNiRRAUaxMPKdCxydTc6KydsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk7HFhnq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BFE606A337
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dk7HFhnq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7611F00AED;
	Fri, 18 Dec 2026 17:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616782;
	bh=l6FeO4lHDjkskNwMqv0MOCnB3TXR3qPbzGCNPSWp0fU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Dk7HFhnqFF54HVPC45VLph7QESMYYPcd6/PhDdxdcaqTEv9mFEb2wX4Z3Xqz322Zf
	 NH8d7jYYhBKYbduyacb0PF19gL9pqcQWZbFMYKSvepcktvRmXQJoLqNkawkAEsZf0B
	 GKxxqeBqZa6PYwxM6AfGj04Z/8zvQp20aDxatvwqva3csfyd2/jG93gAATuCJtsWVk
	 S2QHHvHd7crTp2ixQxSbNgDRseuPgvBuRxLMXt9w65cFkK+Rt728ORuNHpP8MJaW99
	 pXRGYH6KgV8pDNenbEkMBDmQAsdq+ojtNVOcuQPy4J6FGnMyYOKzBdgd8fac2L33Pn
	 2XYV8Pau4iVPw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:19 +0100
Subject: [PATCH mptcp-net v6 06/15] mptcp: pm: userspace: no ID0 exception
 for RM_ADDR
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-6-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2547; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=NjS03G33HNp9b4zEbiGxbQWL1R/tA5zEW8YdE/yq6Uo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVSxr1t2yydODtayi/Ex31e2Hqvw0LAz2V7uTMyy0ME
 30YPZ2to5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCK2cxn+6S0RSD7ppHOQc0WQ
 mchH8T+75DmPPeuQbz1i+TUif55KEyPDvl3p5qIKi3sWiq/9Zrwk88yv5xJqCxxXL1x8Il2gOJm
 RCQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created.

Then, no need to have an exception to delete ID0, this can be done like
with other IDs.

The only difference is when the ID0 entry could not be allocated, in
memory pressure: removing the ID0 is then refused, while a RM_ADDR was
sent before. This should be rare, and it only affects the linked
connection.

Note that this patch depends on the one mentioned above.

Fixes: 84c531f54ad9 ("mptcp: userspace pm send RM_ADDR for ID 0")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
A RM_ADDR can now be sent for the ID0 after the end of the initial
subflow: harmless, and asked by the userspace daemon.
v5:
 - Name the patch it depends on. (Clashiko)
 - Moved before "allow announcing ID0 addr", for the bisection. (Clashiko)
v6: describe the case of a missing ID0 entry. (Clashiko, Sashiko)
---
 net/mptcp/pm_userspace.c | 36 ------------------------------------
 1 file changed, 36 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index cb14131fbdf4..927b7605c81d 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -278,37 +278,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 	return err;
 }
 
-static int mptcp_userspace_pm_remove_id_zero_address(struct mptcp_sock *msk)
-{
-	struct mptcp_rm_list list = { .nr = 0 };
-	struct mptcp_subflow_context *subflow;
-	struct sock *sk = (struct sock *)msk;
-	bool has_id_0 = false;
-	int err = -EINVAL;
-
-	lock_sock(sk);
-	mptcp_for_each_subflow(msk, subflow) {
-		if (READ_ONCE(subflow->local_id) == 0) {
-			has_id_0 = true;
-			break;
-		}
-	}
-	if (!has_id_0)
-		goto remove_err;
-
-	list.ids[list.nr++] = 0;
-
-	spin_lock_bh(&msk->pm.lock);
-	mptcp_pm_remove_addr(msk, &list);
-	spin_unlock_bh(&msk->pm.lock);
-
-	err = 0;
-
-remove_err:
-	release_sock(sk);
-	return err;
-}
-
 static void
 mptcp_userspace_pm_remove_addr_entry(struct mptcp_sock *msk,
 				     struct mptcp_pm_addr_entry *entry)
@@ -351,11 +320,6 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 
 	sk = (struct sock *)msk;
 
-	if (id_val == 0) {
-		err = mptcp_userspace_pm_remove_id_zero_address(msk);
-		goto out;
-	}
-
 	lock_sock(sk);
 
 	spin_lock_bh(&msk->pm.lock);

-- 
2.55.0

