Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952473;
	b=dQJBwGR01mRI5r2b8RlfzMylROlhAnPLZCjpodm9FUvSWqBEjAt2vCm5RCx7U5g6qpxc
	 K5v+3/HROGcKM4h7DEfpWL+1OvVsAq+z32b69/pG6/WNRd7jJAqFLDkj+0q+iE4IVqVG6
	 MkeEfyJaHMitnBUjH35vZ3JQdfatYNxrKKJB666tZ1MF//7kZg3gr7j/TXheZ2bj2+EI8
	 0Bt20hN4/oNdMe0So1HLYckDNy3kfSeQP519+PIrNYFnffFslOh7as2FbA4gzbUoBJrPb
	 OrVcP4OJ8qL3dW664LF7fGkPQI514B0nCfaR186OPzpKYxRjE+wKi1jGpLxoK2taYlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952473;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5oFORR95V0daqSQ3LLa0dPnC9Ir/s97plXzInItE3m4=;
	b=GAWFHefsBorIDSiJmaGongF9NNkX/PsSWLeVGowhl9rud7/ZETKBbA781QDYnMvcvHFN
	 0uTvNieSnBSahBVaHqOi+En4QMfjAQ9qCL1WGBByJEl5zrD12DHzLi2esjvQWdo19trMx
	 IdGzVbr5TsceYxvRAhPSnTqlgD7+5rpSlIXxyeI3XDB/848H/UJ4YCVby7s9So/APx4h1
	 1O3yNxbqAGXb6wrGFWLFpVE/AXTGB/eVhfRZRZ1Ypnq9pVzzYjVTyl3zJTLaquy7bJD4e
	 9yIu5MP81Qnab/0HmPPRF2H6mPj4Vvwcp/k+9ojgp9Sq5r75lqhfR3Yrv2rcngvD0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJq1nezK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FEE606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJq1nezK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813EA1F000DC;
	Tue, 22 Dec 2026 15:14:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952472;
	bh=5oFORR95V0daqSQ3LLa0dPnC9Ir/s97plXzInItE3m4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CJq1nezKMo5ad8i5H5Scj8gevaecdPcpC54MmY/5QE+8gzKnalFFU1HUHtVoO3/cs
	 +NGiLqdZLmODXAfvA4iH2NN3CBeUfa9bnD6j78SWwf4T/898K7jAhHGt03APLdU42j
	 Z2czhCvkZ+rk5MmwFhOhGG34iQ+VvTVdamZyQkbXd8WSqhE2qL5ZpvO037RQp3Uyqw
	 XYxS1YutgIm5AkRwXXDJZi6y9IPQstFxw4yh/6J8vKI/wAil06zfQsq253md/pvA2E
	 Qj8dr2XVZg4Va9wFvZgGSS4hkDfq3VUjl+mFEd+NhzGiJ6GEHxTTr11NLuI3io76sX
	 1u7uf4PTINd3g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:12 +0100
Subject: [PATCH mptcp-next mptcp-net v8 11/16] mptcp: pm: userspace: keep
 known addr on connect error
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-11-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4321; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=+RsxAUIAZ0LVdp4c8xpLmy1AcfWwuWIcIrkensXFQ9Y=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp/kEr1WXBay5I9rLU9qvH+3hVRrffCu9+s2sC129
 bljasbQUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMBGvzQz/NFLLmG8FHa27U/Lo
 s1bqv/t8607Mc7aeFTij1/XB7tNqaowMZ88fu9IzceL3bRd5Ps3S0Wrqlr1vXP44WYJDp6/+uGk
 8CwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a new subflow cannot be created, the entry linked to its local
address was always removed from the list, even if it was already there
before: this address could have been announced, or be used by another
subflow. After that, it is no longer possible to remove it, and to send
a RM_ADDR to the other peer. MPTCP_PM_CMD_REMOVE then fails with:

  netlink error -22 (Invalid argument)

Only remove the entry if it has been added for this new subflow. In this
case, the entry still has to be removed: the other peer doesn't know
this address ID, and the userspace daemon can use it again with another
address.

This issue was found by an AI code review agent (Clashiko), and can be
reproduced by creating a second subflow from the same address, but to an
unreachable one.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
An ID0 entry added here, i.e. after a RM_ADDR, is still kept after an
error: until the ID0 exception is dropped in a following patch.
Not handled, and not new: in theory, an MP_JOIN received for this
address could use the new ID just before the error. But the other peer
would have to pick, at this precise moment, an address that is not
announced.
v6: new, Geliang's patch was no longer removing new entries after an
    error. (Clashiko)
---
 net/mptcp/pm_userspace.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 220ad199caae..605682b1a223 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -53,7 +53,7 @@ mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
 
 static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 						    struct mptcp_pm_addr_entry *entry,
-						    bool needs_id)
+						    bool needs_id, bool *is_new)
 {
 	DECLARE_BITMAP(id_bitmap, MPTCP_PM_MAX_ADDR_ID + 1);
 	struct sock *sk = (struct sock *)msk;
@@ -108,6 +108,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		/* The initial ID0 is not counted, like with the in-kernel PM */
 		if (!is_init_id0(e))
 			msk->pm.local_addr_used++;
+		if (is_new)
+			*is_new = true;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -177,7 +179,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	if (skc->addr.port == msk_sport)
 		skc->addr.port = 0;
 
-	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
+	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);
 }
 
 static bool mptcp_pm_userspace_get_priority(struct mptcp_sock *msk,
@@ -256,7 +258,8 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
 		goto announce_err;
 	}
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &addr_val, false,
+						       NULL);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, addr,
 				    "did not match address and id");
@@ -365,6 +368,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	struct nlattr *raddr, *laddr;
 	struct mptcp_pm_local local;
 	struct mptcp_sock *msk;
+	bool is_new = false;
 	int err = -EINVAL;
 	struct sock *sk;
 
@@ -409,7 +413,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (!entry.addr.id)
 		entry.addr.port = 0;
 
-	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
+	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
+						       &is_new);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
@@ -427,9 +432,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
-		spin_lock_bh(&msk->pm.lock);
-		mptcp_userspace_pm_delete_local_addr(msk, &entry);
-		spin_unlock_bh(&msk->pm.lock);
+		if (is_new) {
+			spin_lock_bh(&msk->pm.lock);
+			mptcp_userspace_pm_delete_local_addr(msk, &entry);
+			spin_unlock_bh(&msk->pm.lock);
+		}
 	}
 
  create_err:

-- 
2.55.0

