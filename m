Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656612;
	b=0JYz4Jw8y5++9sjdtvGlPTWZbVrC+hl6krz9gczuZCKP12U+G996iLeUClQUPIYuddV0
	 A3ZEPwfXJZOTwwJ7PV1W9cMDlWbeAthZgyk1rCjCR1SQpLeZI8HbqoHyl/V4mmQAHEz2B
	 aM3kWxqry7R8xdgY1mf7HcmszmARKfi31OslKL9GDcTwQ5QGlCZNZ8t2LQTJJuADVvQUc
	 TepXcbJE73yjBgiRWR59foJfovAVilhXqZ7uQ63nQIyfiJKxrRbJA3dEqldZp54rkzjo4
	 2s18jef0jdHDDXp0axM8Rc8VfdG4H8U1JJ9pyl95QON+R2+MRo5n2ywKnibCYmMIdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656612;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nR1nZoze7Mt9fs6+d3dvWe04eESzG2oX5cAc+rmm6hM=;
	b=0wpRpR1j6SvCDETZkoDrqqCpgT5gMKCj1wr9bq5HY+oOOk0/LsUHqr5vEhHZ2mxSVrMs
	 2nhDWn9K6Rsy2/j3tTSDjOyzXlWXGyizQYJOtheAC6koFy049h5s4drHPmHDy+Niep4rA
	 XeLZ4LhzhlU7QABiZIn7ciqEiuHRfyPahtLjXi/l4L7jI0MGYgE62G/r6r7yTJnV04qyt
	 Pp3G1Q/D425nXcZtR6r5imyYCq/HYRexkFtVKZeRQXJoJbSME7OdcvD5HYUBislMLRN6q
	 e45TJZ1puC3+gvj5HYhIrymwO3i48sxNp2O+ZqKo7Ey6bqgPraAZlw8bjTkc4c4f0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDn7OYS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCDE606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WDn7OYS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1A8F1F000DA;
	Wed, 30 Dec 2026 18:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656612;
	bh=nR1nZoze7Mt9fs6+d3dvWe04eESzG2oX5cAc+rmm6hM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WDn7OYS0vxEqS1Pj6bVtN4wPmfOu/8CbqV0lUxjXRR2u8+jOtJvLLf6wkh38nG4xX
	 4C4rIOvaG+Nw9mvjp5xsclp0SXSi1atgNBo7AcewlzDK53Y8BzH6rUr4TXqmzFZxcQ
	 hXImfMCXJKdkW8JC3rTG6l/9m9viwcIhmrU9yKg0SIqHfL/4SWpealML1skRsFlUv3
	 aS2UZfBIBAhTP+Ordq6Jf+B8517CaLn3FdAgsLVF4yWpmXT6ATAN9cNm69Q7LVAqyG
	 j2LkLiTOHWC/RvdIK9214Jj9ahCn8gSZxLYbnJVNPT8Nr7s9Z4pshniPrRxUOqNJY0
	 PgjMe/kAwP2XQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:52 +0100
Subject: [PATCH mptcp-next mptcp-net v11 19/21] mptcp: pm: userspace: keep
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-19-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7096; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=QOOokTLQXDZlQxmFoTLb3nHOcRxoxnLp2duepSv3Xt4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNgwLPXpbbJ3sgSsAg8sb0df8fb8jMXcb/4EKG6kTDZ
 OWI6wf7OkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZircrI8EdwRsi2Ord7xqt+
 fItqfRTzTELsy3oBDlFGt9z95z+WbGBkOFO567/109iZRrVnV3jHxAhv5ux1+iwjXe/jtq9h3pN
 9jAA=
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
Not handled, and not new: the flags of a known entry are not modified by
a new subflow with other ones, MPTCP_PM_CMD_SET_FLAGS is there for that.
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
v11: rebased: check if the connection is established before looking at
     the new limit of subflows.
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
index 23f99046f5aa..399c67ddeafc 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -136,10 +136,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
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
@@ -151,16 +149,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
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
 
@@ -443,6 +435,13 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
+	/* Too early: the entry could be the one of the initial subflow */
+	if (!mptcp_is_fully_established(sk)) {
+		err = -ENOTCONN;
+		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
+		goto release_sock;
+	}
+
 	spin_lock_bh(&msk->pm.lock);
 	if (msk->pm.extra_subflows >= MPTCP_PM_MAX_EXTRA_SUBFLOWS) {
 		spin_unlock_bh(&msk->pm.lock);
@@ -596,9 +595,6 @@ int mptcp_pm_nl_subflow_destroy_doit(struct sk_buff *skb, struct genl_info *info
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

