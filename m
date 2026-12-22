Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952476;
	b=0m+Q88ywVRJKQ9/Pe9OkpNB8gsEEum6ymw9Da/Yp7NomDitB4v2KuyJH6o3qyH3MjHY0
	 Fx0dSuzN6RMSoY9f0vo3RGNktpjdlrcz8/eWXRWzUE2jxsLa+hUa20/LQ51y28e07cbUB
	 C0znVSFgnrylp3w4aDnYRlsCAJRRMUP5xIYSISiqnancRftCMosiCE+N8UdiFAwJTnvV3
	 1T/T9mo087QMgfKf1hhJMkaFFA5GqGJz3VVwaSbwsEfKnHszO9NiBF6GZgll+OHCSNc4D
	 Ec0kKrvI+VSMxBScyz6Hf3QT8SfQLX0EBdkDPm3s0e7JnsBf8Eqz+fcTerhe4Gm6MdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952476;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TeTbRCIIdHYoSr/jcbsi+QAvtVlbpSSgclrjkMU1hSk=;
	b=aojz/eJtm0yA+LJkyRoVVOGcb3qVqhxLRf6KM6LfbD7DzLrVKjVZMGSH+AbYNpOASyyF
	 yyeIvTjyAcVztvxpKhBvA9T8VhkwM6MpML+wGMv6u/1Kb5/vEJOUR1RlhGwLbBDWYHc+Y
	 FlDHjPVm+n4TpeSrG6Iww55dhsKiiGC6dJVDAHrcyVrSQAw319bLVv7/+HsaNE5ijJpu4
	 BfZ2nn5cUcTqGGXP3wF1u7HN7tPav7FrTY0y+zmmtsR6sZcVTW8F2PzAqBMoFkW3OM1RZ
	 tEX2lb8zC/nG+499BySqQKjAuM/ca7Jg8SRfKcBQ7MRvbUhvaHFvGO8ISmm0+AjFQHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwOIYk6j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8953606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwOIYk6j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC0B1F000D9;
	Tue, 22 Dec 2026 15:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952475;
	bh=TeTbRCIIdHYoSr/jcbsi+QAvtVlbpSSgclrjkMU1hSk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HwOIYk6jvI+DCZU82LUtn2wtMc/nlzvpW8JVDD9srFNbViMxgVG2pMTUb8swuNuup
	 ihygpYwMaiv2+AMGbsajrDj/r4OWUURQz977mcD1gkPfi4WNouf7pgdbLh8n8FT2Rb
	 FK+WrChH+TVpCchHzrpD96NNMRKTokHK1DVxMb6PCIT+iJTli2+PuVWcYn8KGVHZ20
	 jdjFyBaFp0CnoPKTlBaq4g0+9AybjVrJ+JLIW16sHL5NC4Vah4Pu4ORGB2HjsRa/P6
	 VVoGwWLRTFKDvkHuEhqFPY0jmDvlGmK2fpsUI9uV2U1mKY3BeLSeYWSAXJbmwxvdyA
	 hoReiJzTqtKdA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:15 +0100
Subject: [PATCH mptcp-next mptcp-net v8 14/16] mptcp: pm: userspace: keep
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-14-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5781; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=pdZTm1N5KtGwv0wdq0usRwo+tB2KYIoq/8BY9Pqum0g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp/eGeZ/6mfO7/nBqeuY02R+2QQFmfMfs3iodiP72
 bGp97fP6ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZjIoX8M/8s0d7kavWs+KT97
 ZffU3BOte+L3ZreGC4vMmrO+p+7KdEVGhuUrZCpnShqvT/E8/+jvuhVvP+3RyJiXceSj7gRuSen
 pq/gA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

With the userspace PM, destroying a subflow also removes its address
entry from the local address list, even if this address has been
announced, or is used by other subflows. After that, it is no longer
possible to remove this address, and to send a RM_ADDR to the other
peer. MPTCP_PM_CMD_REMOVE then fails with:

  netlink error -22 (Invalid argument)

Instead, only remove the address entries when the userspace daemon asks
for it, with MPTCP_PM_CMD_REMOVE: mptcp_userspace_pm_delete_local_addr()
should not be called from mptcp_pm_nl_subflow_destroy_doit(). This
helper is now only used for new entries, when a subflow cannot be
created: no need to keep an exception for the initial ID0 entry, nor to
add a refcount for the addresses used by multiple subflows.

Without this exception, MPTCP_PM_CMD_SUBFLOW_CREATE should only add a
new entry if the connection is fully established: if the userspace
daemon did not wait for the "created" event, a new ID0 entry could
become the one of the initial subflow, and be removed after the error.
It was already not possible to create a subflow that early, only the
entry is no longer added.

This is a change of behaviour: after MPTCP_PM_CMD_SUBFLOW_DESTROY, the
address ID is still linked to the same address and local port. The
userspace daemon now has to use MPTCP_PM_CMD_REMOVE before using this ID
with another address or local port, or this address and local port with
another ID. It was already the case when the subflow was closed by the
other peer.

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
v7: describe the issue and the change of behaviour, and clarify when the
    entries are removed. Still no Fixes tag: better not to backport a
    change of behaviour. (Clashiko)
v8: only add a new entry if the connection is established, not to remove
    the initial ID0 one after an error. (Clashiko, Sashiko)
---
 net/mptcp/pm_userspace.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 605682b1a223..8a46b1698b3a 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -120,10 +120,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 	return ret;
 }
 
-/* If the subflow is closed from the other peer (not via a
- * subflow destroy command then), we want to keep the entry
- * not to assign the same ID to another address and to be
- * able to send RM_ADDR after the removal of the subflow.
+/* Only for new entries, after an error: the other ones are kept until a REMOVE
+ * command, even without subflows, as the address might still be available.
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
 
@@ -413,22 +405,28 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	if (!entry.addr.id)
 		entry.addr.port = 0;
 
+	lock_sock(sk);
+
+	/* Too early: the entry could be the one of the initial subflow */
+	if (!mptcp_is_fully_established(sk)) {
+		err = -ENOTCONN;
+		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
+		goto release_sock;
+	}
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
 						       &is_new);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
 				    "did not match address and id");
-		goto create_err;
+		goto release_sock;
 	}
 
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
-	release_sock(sk);
-
 	if (err) {
 		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
 
@@ -439,6 +437,9 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		}
 	}
 
+release_sock:
+	release_sock(sk);
+
  create_err:
 	sock_put(sk);
 	return err;
@@ -555,9 +556,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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

