Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851157;
	b=g0IzkkIBUmelGJ5GCqRqG/TMkng/ZRFYEYv1tpnjGTjSILD5R8/yrEMRJhuUCLQbVfiF
	 SYKjZX/ARp9EHT/nVTNpw/gfP+TQK5UQ1V6ml9nP1Jkw/4GPemPFoAiQhwmKd77QAmSqu
	 ZC/tOvPcBLsXcJi4ryGgZhWlYJUTxQs3PK+4e5i1Mnw3bsE35+n367IJBdVKJsAAiPfCT
	 IdyFxK/2O36Cuh/jwcIYZPBIUuzjsoGAkp3oM8KeZmurvDkvJd8mqQmAM/xgNjIxPlSCb
	 khk6j69QpbKWRbKJzSf4boybx2HTRLhDDgmz4qtXwAkx7l5nIUUfCkTg6Hjl7p1oI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851157;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nEZDf5UwfzfgaDlZrfp4GHfZ8aO+fY6QdzpnNL7Fw8A=;
	b=2dPmHbqScPb0SWYvwsD8H71Os6Qso2geG1SJLrP8qm+H1IfKyjda3eQWC4AM9zilDK2Y
	 bIZ1vUFHFjOKaFFTmvWXaJ4uHBNd86o24QaPrQFDoymgqBzxsW4EXjHZLM3ZCGgcwk6Lb
	 wbw1s2Xq+ygMaRCf4B7pBSPkrKenQSCo4iciu++u5sFAMBwtCXI/p1UhFNWWBmvFx8hhw
	 gJJTRigihG48Z71LPZv/VPceiSXo+Y4wuYOeaRJE9lmywM9YTBimZLTLFwN0P65ldmbB+
	 712NRjFPZR8OHSfaf1qOi6XykF4qlFmnTdTu861V509uAWFiYGZGNlm7d+ZWZBJunuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxi19h3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBF9606A6A1
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxi19h3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D66D1F000D9;
	Mon, 21 Dec 2026 11:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851157;
	bh=nEZDf5UwfzfgaDlZrfp4GHfZ8aO+fY6QdzpnNL7Fw8A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Yxi19h3IHhol47C9CxgGjg/lKmKD1roIT9P6grpDENSkabLDNb0iE2CgMOs6hDm2Y
	 WweFwLUnxHX3V0yNB3OoQmoDpzOpR+wec02x3aeVmHuqrLut4FJ7jSCJOK87ZuD2PH
	 c2DFBbWpaI8SxjPCFaj3aEB75woxbvf6IAUCsLeQ1V2+eE7NkuwSFjzicz+1VEVqWK
	 nlN4VvWcm0t2NsdUCQGVK2qC1Kn1wRpokKv6xKqnEQNXwUCnMnkWkM65Wz7xecZ5HP
	 MxTOfz4xxeg8lkLpPWW1MKrjQVdixoK1nHlU9OloN/xcdRAm2UTfjpsomQipKN11i8
	 5zSq+3+U+AsJA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:31 +0100
Subject: [PATCH mptcp-next mptcp-net v7 13/15] mptcp: pm: userspace: keep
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-13-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4305; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=CPX81Gyxyk8l+praCYcxARS3NjQe44k7LcyISsot7lk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OTi+zFQVCe9xPFHMr37jGJex7JTDfsWqk8KCn+xpC
 LjN7NHTUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJFHJgz/NDoDWiuPnz0u6zLJ
 /KnDt8/5B2cemXCC392c4Z9n+566tYwMew7b6O1sdGk3EljXWSvUFBDx0NlB6YLfzw/iNgqlO46
 zAAA=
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

This is a change of behaviour: after MPTCP_PM_CMD_SUBFLOW_DESTROY, the
address ID is still linked to the same address and local port. The
userspace daemon now has to use MPTCP_PM_CMD_REMOVE before using this ID
with another address or local port, or this address with another ID. It
was already the case when the subflow was closed by the other peer.

Note that the selftests expecting the previous behaviour are adapted in
the next patches.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
In theory, there might be no ID0 entry if the userspace daemon tries to
create a subflow with the ID0 without waiting for the "created" event,
and this event is emitted just before the error.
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
---
 net/mptcp/pm_userspace.c | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 0abf85835771..13296dd196aa 100644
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

