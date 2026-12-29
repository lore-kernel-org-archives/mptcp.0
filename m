Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546080;
	b=4eTXSNPlLgIMmw4cJC5RDwyGwXScmxTBDrTYzRKtlP/I0BQSP5E8kbkpkRuFO9Vi6FNP
	 175kJWHSwFbM5MP+BA5bLcfOgdYW2hW/+XKfFzttuzX+jo/bTa7XIMFwEqeTmLua45dye
	 E7mChQcBhcxuXcqi+Zh9GSvG/D5ozspz2vlwMgV/uEdfQxeYWupgX+WCOyrxcGei97l6v
	 /5daQmRBdvre71vo64oLp91VcLrRsSzCXaO+kiiJmaatcp7mWQExvJ0wR6/ZwgH8Uchli
	 6FL1qYtQ364KrLwipY6CyGd7eGFnts+jU7OS7OKc4SrzpNyeiXskBtgrmtaBc00botg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546080;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/XMvAJ3aOkuW8LaoJFFV7oHxvL1QpbjTO+2hEeZP+ec=;
	b=FTXwjOznWa55OH/7UR2d4w3eOXmn4io6MyS8+adaAlskOLXBfRHkIls7isyow47cmx14
	 1qNJGGTvQ68YIqEDEu6jbEi9iIEFB9xpkTN3e5VHC1KxsgMN8sR4pMyBBFfWJsX105HjA
	 uH7U8O3v2B/OD4e+1pwdYs/2QECTRL0VnE8FGGJVMYUXkoCkrnxCDpVbon3twDXyeoBUr
	 y9ZlG3MiNfkyQZhXLdWFWog2llnmopUVHrJ7YsAgFM1dqurkkR0mj/8ZOnamB6+qzRgrd
	 2MeCHsjnV92f206eSRsznO0K42H08OhSvfqctVxkQAW0XLh4+KxJJAZQzNSY5mln+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCTgtthW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1AD606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCTgtthW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A37B1F000D9;
	Tue, 29 Dec 2026 12:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546080;
	bh=/XMvAJ3aOkuW8LaoJFFV7oHxvL1QpbjTO+2hEeZP+ec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GCTgtthWCjFbw154LJnH5K/czEBDczw9JFQREHn0R/tEncco5hrInqM4aPhaWzJYN
	 Mzv/lLk7llUN8Jyf7W0VcEsHnvLN8I0bLN7EiyAhLH9nW9wvIbxHmOwunC7jrlmsld
	 tTGprUIzmAyQLWYsB/ApY/TbwFACjMV1OXbSsI4nWQ9jytNhhKQjYMfYZT+gmAmj45
	 ZIxcrDs83BAhin8FRSyVAsPeepm2rZ0PJNUnlts9Wj/nGPFiSEE1l+DfOvzh/Nviaw
	 3y18lR8hvaxa6Gj3BUerP2s7UZotGz8fCCspmnXbw1zsqMdisQh1ylZnecb+rjHZOJ
	 D/T3LUbTBVbWA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:22 +0100
Subject: [PATCH mptcp-next mptcp-net v10 17/19] mptcp: pm: userspace: keep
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-17-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6956; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6ISmrCgZ8u4ma1ZKXSqqsAFsdxLSnNnplaxUiZk+0Qk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF/VnPLg+6TqTZ6COmN8LSdOEl3IZN68pRvGEGa0Sb
 3wsVvOqo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCLpzowMixMk7z7td51ctYh9
 p47pGu7A5ANv7upnnrjldv6r6AG5Vwz/FBsOhkVERwZEsKcF8cyX8ZvJsXvhjPgz+zmvsstGe0d
 zAQA=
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
other peer. The entry is still counted in mptcpi_local_addr_used, except
with the ID 0, and it keeps its flags and interface: only the backup
flag can be changed, with MPTCP_PM_CMD_SET_FLAGS. The Netlink specs are
updated.

Note that the selftests expecting the previous behaviour are adapted in
the next patches.

Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/403
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Not handled: in theory, on the server side, an ID0 entry could still be
added before the initial one, but only if the userspace daemon knows the
token before the "created" event, and sends a command at this moment. It
is then removed if this command fails.
Not handled, and not new: an MP_JOIN using a new entry just before the
error, see "keep known addr on connect error".
Not new: the number of subflows is not limited, fixed by "mptcp: pm:
userspace: cap extra_subflows on Netlink subflow creation".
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
v9: describe what happens to the flags, and update the specs. (Clashiko)
    The lock is already taken earlier in a previous patch.
---
 Documentation/netlink/specs/mptcp_pm.yaml |  6 ++++--
 net/mptcp/pm_userspace.c                  | 26 +++++++++++---------------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/Documentation/netlink/specs/mptcp_pm.yaml b/Documentation/netlink/specs/mptcp_pm.yaml
index 39f3facc38e5..0564c0d29843 100644
--- a/Documentation/netlink/specs/mptcp_pm.yaml
+++ b/Documentation/netlink/specs/mptcp_pm.yaml
@@ -366,7 +366,9 @@ operations:
             - token
     -
       name: remove
-      doc: Announce removal
+      doc: >-
+        Release a local address and its ID. The removal is only announced if
+        this address has been announced, or is used by a subflow.
       attribute-set: attr
       dont-validate: [strict]
       flags: [uns-admin-perm]
@@ -389,7 +391,7 @@ operations:
             - addr-remote
     -
       name: subflow-destroy
-      doc: Destroy subflow
+      doc: Destroy subflow. Its local address and ID are kept until a remove.
       attribute-set: attr
       dont-validate: [strict]
       flags: [uns-admin-perm]
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 825ea9a28353..840881d000c9 100644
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
 
@@ -448,6 +440,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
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
@@ -594,9 +593,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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

