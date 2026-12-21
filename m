Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851151;
	b=I9DpL1ZuXyL/qe5AZSpv3Ukk8tMdBK3Yr9qMC00M/uAbgVL9nWQVTRNp+NwKgn7ab23x
	 UW8nTJ6lGfzjKjjyZvk2zngsbmsGP+W98L4VuesyzmT7wlRegALpVBrkgN1K+RsOA71Mz
	 rDGJ4tKPlBE4VxTywKMeSXYDn4NwTiwNX+F1/gbuvRCD/79FqStvsLM/21dtS7KQskoRG
	 /fjSs5cA8h19vxBWWJ+657dUMGPL/sG9tJFi/Fj6qbkDMD1v226IGhT1Jd1EdCa1iAZYx
	 +5Nhl9KoM/gpl/yEnVs64pyBv+D/U1Tdp9AGvVKe/c4yE/c/WbN++AgWj2+emUUBPoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851151;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8EeB1lDftqUYdkJCZXcKdq4GU0GhZbISjKXRVBJwyiw=;
	b=tjHGy3t4tiZ+g8W6Th8LW2kzriMxYsrwcWoA7cVjz7nJlZXkm8t0nIlN4B0458K1CzXX
	 e8KZh+KPVIhtvSA9KSFYHdW1EFTxOTz01B+gTMH1B3x93SHePmH5KPpgguFZWaVuHOuju
	 6PLnSZoJiaaHdI613ELzAGFlT4wl/Y3X90FlLbp7AFQaI7hnIjaUSlzEtXAh9Kir3kw4h
	 B1E7mIkoLVHJqfql+GZActwVppbQUaBxg6zX4bR9fRSEKCmc+Gfw6B/JG2BY9sGCgA6n5
	 k1duVaweTQKS+DkS1mm2FcDYt+GxhOBCWouCnBSVqIanKr/oF6i1VoHxjQqbLMCTMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpvmM+Xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03F060A263E
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpvmM+Xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295861F008B5;
	Mon, 21 Dec 2026 11:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851151;
	bh=8EeB1lDftqUYdkJCZXcKdq4GU0GhZbISjKXRVBJwyiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EpvmM+XuCOXYxiiKOUKOjDKCAGCOpoyWRiu+wZEwfpeC9G1DsQP1UwASz5FJKv2w1
	 OORgh/EXd3DUknIn0KXOwv00MZro03GRnkEvglX/06pve/cTr1/m/Pyn9g+wSaz4UV
	 eCZpGVwpU90VQrWzE80+nhyk0nzZ7GJxi2daQIxp9vfH1SlHwUXfT+OQLGEbK6nlDO
	 qponJKVQKtqOeMJzy3CtlwvPatKtVIW6+5yjNseYps2BMUntwoya2/3YSANDLm5CbX
	 hGh0sq7YiOnTWn7FpD2PYEeJknifneuC8brK8YZlFS4uimQBYdmcQqkM6mczKi67zp
	 HXW417WRu5Nqg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:24 +0100
Subject: [PATCH mptcp-net v7 06/15] mptcp: pm: userspace: no ID0 exception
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-6-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2808; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mJ/cE33OLfy3ZyUXBsxmVmBUUEAprUHOrf3gTojTXq0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1ORgjHmvYiSql/57Vc1Oo23uH0vWtCRdm2TVK/lXLj
 Xg+nXNSRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwES4tzMytCxdJ2s+ZeIc/s5K
 1s/974U4N3Lrntr5JMci1JDjexybESPD/IubpG6uqu2Z1Pkk72mW+Hcp5zdSE5pfVDKrii4/5fi
 VHwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created.

Then, no need to have an exception to delete ID0, this can be done like
with other IDs.

What matters is now this ID0 entry, and no longer having a subflow with
this ID:

- Once removed, the ID0 cannot be removed again, except if it has been
  added back by the userspace daemon in between.

- Without any subflow using the ID0, removing it is no longer refused.
  Like with other IDs, a RM_ADDR is only sent if the address has been
  announced, or is still used by a subflow.

- If the ID0 entry could not be allocated, in memory pressure, removing
  it is refused. This should be rare, and it only affects the linked
  connection.

Note that this patch depends on the one mentioned above.

Fixes: 84c531f54ad9 ("mptcp: userspace pm send RM_ADDR for ID 0")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
v5:
 - Name the patch it depends on. (Clashiko)
 - Moved before "allow announcing ID0 addr", for the bisection. (Clashiko)
v6: describe the case of a missing ID0 entry. (Clashiko, Sashiko)
v7: describe the other differences. (Clashiko)
---
 net/mptcp/pm_userspace.c | 36 ------------------------------------
 1 file changed, 36 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index fd460e7385c4..b2f36daf1616 100644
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

