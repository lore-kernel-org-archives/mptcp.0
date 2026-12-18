Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616789;
	b=ABBKukC9snRSNpedP8nObxE1Jd3XZSw8D+0UG9sv0PrEIsb93f8YsXSYmJ/XMBx4BjBZ
	 jwFJkH6YR17ilryVUd35iEyhF8465moYhRyi8ePKvkOiO+dejlfcz02/j+T+6msnDzQla
	 76tXuf+X6ZUWG1euTy8Wy1LlQMgLdBc9uFHGPmaAx3z9R1mjTvoLPr+uy9MlWIf0DnQ8k
	 /8H/Do/pDHTgtT7yHuSvACfhhEeGbfuI10mc4N40WE2xoEpHLwLmf7u3Lr5Glk4lss/zP
	 jwxmEfIx5RQ3aMm8vmnMRJAR2UglpuwlNSHMmK5PJGhqLYkq+phs9phVXleyB5PCStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616789;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7nWU1LpkRyz0oSDLGGpvBHbRC9WN0d0xUZ0cOUGzqgU=;
	b=T7OFBgi1vWPMk+d2BGLp8T091yiOgHW0/+TG0853ysnUYREy1l3ReQDd4eFHGGfwGvDq
	 cVMjkZDPq3fQFUQ/P5yluWAz4OdDJr3Ii/uPAD/bwi0SS92aqCPRP0fvyYaUNwRKK5vHb
	 wFyjaNqNpZwf+I76Bez7BLdbv47c7fbFusi7ub2mTFMZ0PCMHEU6hbX5KZHbdt8n7rw8H
	 E6k1CnPI89dADjPb6atmn/5WyBPSjkFpfGZejpvSrRBvDPcMdxC3aQvXifUMZJvvzHpaC
	 xCbj59/4Q9uBGlR5rCTOhM71WRdK0dDkkMyazdGjDt6TBKliSFzrywgoKiiicFdU+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTw6yXDG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0C7606A32E
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTw6yXDG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 408921F000DA;
	Fri, 18 Dec 2026 17:59:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616788;
	bh=7nWU1LpkRyz0oSDLGGpvBHbRC9WN0d0xUZ0cOUGzqgU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bTw6yXDGmQcv06mN0+Y7zS2lelTvM/Gu89Yec9q10Bna8QEsgEYNO5bzdlehQnkx4
	 9+hafWO/PGfqKYKxbLM8+3sl/0hBUUHR63Hdgw7KtXbi3BpFXQSsHT766E7pCF7VE5
	 hLr1ymtRvvAenpo+xYxfbW5kgPpfOs+dRF/aKFADEHTMVGZvKDZEURkn7L38LEiefs
	 RvE2fHSHmtnaRuXeoh/7Wx3lIn+iGs3wUvLwZff+hqH18HX6b9yK39qwMkHt/wPbRg
	 NtkP7PVM7s++VWDsu2Xah6/sI5Qf179+PyiEiZ5ya43wFj87So20lmaGBASUNemF0W
	 9M9dxxM7f1CMQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:26 +0100
Subject: [PATCH mptcp-next mptcp-net v6 13/15] mptcp: pm: userspace: keep
 addr on subflow destroy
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-13-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3221; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=a3oGICxyJY+dApZ9BEPQTCXSpMCET4Ll/G6OrxJZPyM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS1q/2PjuOX43a4epQEnElwJf81lcr/ua+QU4bhv57
 r6x3sqvo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCJf/RkZ7h874nra9F/Qlf+c
 Fr59ExuOTJ3QLyhXFLgt+iDPTaPwFkaGq6K6C+7GMAeG/as2n9zz8YX9XWkLifjZ/rP8lhin+Dz
 jAgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

With the userspace PM, the address entries should not be removed from
the local address list when a subflow is deleted, but only when a
REMOVE_ADDR is sent.

So mptcp_userspace_pm_delete_local_addr() should not be called from
mptcp_pm_nl_subflow_destroy_doit(). This helper is now only used for new
entries, when a subflow cannot be created: no need to keep an exception
for the initial ID0 entry, nor to add a refcount.

Note that the selftests expecting the previous behaviour are adapted in
the next patches.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/0d2025431ba1b2a34da3a1747880d7b23779cf76.1782513313.git.tanggeliang@kylinos.cn
    rebased on top of the previous patches: no ID0 exception to keep in
    the dropped helper, and no decrement for the initial ID0 entry, not
    counted. Commit message reworded.
v6:
 - Keep the helper, to remove new entries after an error. (Clashiko)
 - The counter is now decremented in a dedicated patch. (Clashiko)
 - Add a note about the selftests, and change the title. (Clashiko)
---
 net/mptcp/pm_userspace.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index a12ccdaee1cc..c8cf1dc8a233 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -120,10 +120,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 	return ret;
 }
 
-/* If the subflow is closed from the other peer (not via a
- * subflow destroy command then), we want to keep the entry
- * not to assign the same ID to another address and to be
- * able to send RM_ADDR after the removal of the subflow.
+/* Only for new entries, after an error: the other ones are kept until a RM_ADDR
+ * is sent, even without subflows, as the address might still be available.
  */
 static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
 						struct mptcp_pm_addr_entry *addr)
@@ -135,16 +133,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
 	if (!entry)
 		return -EINVAL;
 
-	/* Linked to the initial subflow: only removed with RM_ADDR */
-	if (is_init_id0(entry))
-		return 0;
-
-	/* TODO: a refcount is needed because the entry can
-	 * be used multiple times (e.g. fullmesh mode).
-	 */
 	list_del_rcu(&entry->list);
+	if (!is_init_id0(entry))
+		msk->pm.local_addr_used--;
 	sock_kfree_s(sk, entry, sizeof(*entry));
-	msk->pm.local_addr_used--;
 	return 0;
 }
 
@@ -547,9 +539,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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

