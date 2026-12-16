Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421206;
	b=G332G3WRcQfTCb+5E6nd9IaSd6eiRAUH1PKwxSZzUrDjHhePeDINHzP6qT4PrldrMEqL
	 DObQ8OtEhgboiaQneZ3tm11ZhTIbZLacm2CKF/lwmY96FT88Uv6hcW5cKpBF8Grn7zfQz
	 CDO0U0DbN0QenvxbQBniLklXGK3vI5HJB+hT1gODlCNSSe3sGm/GXhWczYdMgXC3rn7oT
	 mXE0dJC754glR6K1mNXUeKD03278E/4ezKckMjCNZl5rCdUy/sbZy1rpJfAmp/18HQxI7
	 Lqq+LMmzFHkWkxS01N7n84LN7kUCDnk8NPt1dgVH1nRQUvLWbsK2bzFxv34Zh34YHxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421206;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=psaB4npww3ulOX0KnQ7HshO5Qli04E/94q5gWP8ml/0=;
	b=uAz49k2e2MODjuDQMDMtMV6W4ydkSl581FoQUWrpTRfXWdRready62Q0fJzoi98zp79y
	 EZZ/dRV5+GSd1rNOUFX/C49ZagfbnKSvhvgJQjVc1d35zNN98+IRqG4JcfPrB9C2CeMvm
	 cwm0cmS0+YzXfcbsof5Rdxmo2pM2yS3dYVXbna/RWZkhxZqkySlJjIMQpX/NUW12u9uHa
	 eNWZx/Gz6sfE9bY9uGkxOzLUsO16JbtpJk4642C9Ws+1fPYuceGfGmiT551uZ3sLeTNQv
	 HqgRq1T0BvobxrzFglepxbNHssq40vQsSnyj18Pqv3XH3TTGWahajxVBGWpvXuoQuPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBrSljDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDC3606A320
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OBrSljDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C934D1F01568;
	Wed, 16 Dec 2026 11:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421206;
	bh=psaB4npww3ulOX0KnQ7HshO5Qli04E/94q5gWP8ml/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OBrSljDjlkyZGRPaRvPzKqRLu47AhvyPSyF0rlVWFsK9VeZUyA4cUtpd2uIRkjQqy
	 ypdt9gLXf2PM+8wBzeZG90yGvHoUsaSL5x5UDDP6cOzc32WgQIjWM747dQanmsWaGH
	 5aiiOZ9qdjDYMJCsLJ3//JmlsyIAhgwBS2byq3jXOzUrEMjbhqDI1PsJqUQUj00j3e
	 ZCCdkgVbYd7vA96geJ1wdA0h9sM3rNl1ozhnYpk2hzWl+CB59qgXayvQnDzo8679ex
	 GSRNh+CgT29toSbgBKFRtkRp6NGhN2imlVqukWM0DHbORoKZBMRjwtCvFQnp/x+OII
	 LbQUJc4O97cgw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:48 +0100
Subject: [PATCH mptcp-next mptcp-net v5 10/12] mptcp: pm: userspace: drop
 delete_local_addr helper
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-10-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3772; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=KIVx9XPpEhisdXc5G7ziHe/zJ1cu5r4xzUzCfoe7/3Y=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKrqfL/tuPYt9vuHNDfr5817db/H05ZLNejM5NTK4/
 ETV+pbLHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNZrsDwh+/38eWH199bezFj
 zym21Dc5T0+XCa5i2POlcO6xhzd+M/Ux/FPPl2oQKajqyH2fP3P9kUfOjEI9ddt705bk+r8R1z7
 6iwUA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

With the userspace PM, the address entries should not be removed from
the local address list when a subflow is deleted, but only when a
REMOVE_ADDR is sent.

So mptcp_userspace_pm_delete_local_addr() should not be called from
mptcp_pm_nl_subflow_create_doit() and mptcp_pm_nl_subflow_destroy_doit().
Since this helper is open-coded in mptcp_pm_nl_remove_doit(), it can be
dropped now.

When an address entry is removed after having sent a REMOVE_ADDR, the
local_addr_used counter of the PM should also be decremented, except
for the initial ID0 entry, which is not counted.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/0d2025431ba1b2a34da3a1747880d7b23779cf76.1782513313.git.tanggeliang@kylinos.cn
    rebased on top of the previous patches: no ID0 exception to keep in
    the dropped helper, and no decrement for the initial ID0 entry, not
    counted. Commit message reworded.
---
 net/mptcp/pm_userspace.c | 40 +++-------------------------------------
 1 file changed, 3 insertions(+), 37 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 1e20d3b1faab..134588b38481 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -118,34 +118,6 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 	return ret;
 }
 
-/* If the subflow is closed from the other peer (not via a
- * subflow destroy command then), we want to keep the entry
- * not to assign the same ID to another address and to be
- * able to send RM_ADDR after the removal of the subflow.
- */
-static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
-						struct mptcp_pm_addr_entry *addr)
-{
-	struct sock *sk = (struct sock *)msk;
-	struct mptcp_pm_addr_entry *entry;
-
-	entry = mptcp_userspace_pm_lookup_addr(msk, &addr->addr);
-	if (!entry)
-		return -EINVAL;
-
-	/* Linked to the initial subflow: only removed with RM_ADDR */
-	if (is_init_id0(entry))
-		return 0;
-
-	/* TODO: a refcount is needed because the entry can
-	 * be used multiple times (e.g. fullmesh mode).
-	 */
-	list_del_rcu(&entry->list);
-	sock_kfree_s(sk, entry, sizeof(*entry));
-	msk->pm.local_addr_used--;
-	return 0;
-}
-
 static struct mptcp_pm_addr_entry *
 mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
 {
@@ -325,6 +297,8 @@ int mptcp_pm_nl_remove_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	list_del_rcu(&match->list);
+	if (!is_init_id0(match))
+		msk->pm.local_addr_used--;
 	spin_unlock_bh(&msk->pm.lock);
 
 	mptcp_userspace_pm_remove_addr_entry(msk, match);
@@ -410,14 +384,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
 	release_sock(sk);
 
-	if (err) {
+	if (err)
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
-		spin_lock_bh(&msk->pm.lock);
-		mptcp_userspace_pm_delete_local_addr(msk, &entry);
-		spin_unlock_bh(&msk->pm.lock);
-	}
-
  create_err:
 	sock_put(sk);
 	return err;
@@ -534,9 +503,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
 		goto release_sock;
 	}
 
-	spin_lock_bh(&msk->pm.lock);
-	mptcp_userspace_pm_delete_local_addr(msk, &addr_l);
-	spin_unlock_bh(&msk->pm.lock);
 	mptcp_subflow_shutdown(sk, ssk, RCV_SHUTDOWN | SEND_SHUTDOWN);
 	mptcp_close_ssk(sk, ssk, mptcp_subflow_ctx(ssk));
 	MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_RMSUBFLOW);

-- 
2.55.0

