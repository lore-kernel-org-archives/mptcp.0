Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616779;
	b=dzugHq9qmuBmnLVK5IXt/SaQUSVjPU4eYDYBQame0OX5bxVDyrYxVoKuC/aThkV0tFaH
	 1bYOLa7NL0Y55iX6p3m0CKaWzDmrB9OxQJBDNSoJw05GVQz7qtw1pQfD17q/MceLjI7KS
	 MTxdPVme+QJV7jXb1fFKjHZA7jtkT02QnIj/4xVzyUWsnkN1SkzXRlFpms1l17ry6VWoK
	 IJ4dj4kITo6dCjMC3A1FUkKFC7Oi4jaTu0AnoZl6gOPp/ndqt1FkqF48mhCvzdeEB5y6M
	 6jvnqt4px9aYZDLEJ2BXbCGLKL3uNq5Gl5yUEczkISuSmBaWTS4XrCAl/SGUH0o+WPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616779;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M+z28v3sDd6sEje3S7OWKRLr1qNbkXs6mkwBrZo6C6U=;
	b=dMciHwZcdPJ4QpC5GGbeDlDmHT6kNXOy96WNIhfcOOhXC/sRxDP9AcVQ4erApCkvN3wG
	 xVv003sw0SKDuhFyAamEtnXd/lD4/4R8GEqUm9fWLFkhdaUVVv/YWfjP6DPXXJroFS1Or
	 3/6XcWGA7GeAT87bj8tEKN4zura6M2DML93JYWXKzxVPpk/NPaJcwnzp6hVx4Ws6xxVb0
	 mbsVt7O/0tiC+8uKdUTgOnxWHMn6lpvsmZd6J0Oh6PUXDLQyncbklcXJouk8EKXffSZa3
	 8peL8g6Vf4dFYrk9N0pGUdAP47tPbua2mkkW3EhQmw0Th6nkR64l9U1yinoSFqaYRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7XO9Ik2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCB9606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7XO9Ik2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B4921F000DD;
	Fri, 18 Dec 2026 17:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616779;
	bh=M+z28v3sDd6sEje3S7OWKRLr1qNbkXs6mkwBrZo6C6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G7XO9Ik2y60M/0ZV4QqPiFNNA/NsJ+E0ggyCbfVJvvpJtOgF+acvsvgtekk7CF2oF
	 BK2aBcv2gUgjD6LZRHjIYl4jodILlBsazijRTzH2XLIbWazQpN2+YyVKy827RiHjjZ
	 p5jh5a5UoPAau1RJH2yQlooUhjRynwAH5fai0H9KjwvEDvfE3s8F9laMSq+0ibKUHq
	 XKGVZ3yeDVDJ9vXpeJl3ZLk2nLt3eZNgjLVHB9v6jLpBox5wjdOlRS74sWWWGALxeR
	 pBoSiwwGwo9egjreq121q4o81oskoKThdRj2UPdtWx04ShAIAPFszW2T36Xgwa5c1g
	 UOed0aW6ENClA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:15 +0100
Subject: [PATCH mptcp-net v6 02/15] mptcp: pm: userspace: properly handle
 the ID0 case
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-2-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7688; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=xIUuDt4yjGpE9LwDLd1HTjZkBstvIUGouhNZ3sIjazY=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsldH6gTF6KwFRsB6EGdhksYzQuYwNFvt0MohHKA9w0jfgp8
 oh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsldH4ACgkQfCLwwvNHCpdOIQEAloba
 4RXxUITfHYpV7tsOhqwLGZUcM5j7X2q5YZVbyfgBANtWHPtRvviId5JChOg/PMIODIUR2a3X0LO
 RJHjHZUYD
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow has the
ID "0". It means that when this address and port are used for some
operations -- e.g. creating a new subflow -- they should be linked to
the ID0, and no other addresses and ports can get this special ID while
the initial IP address and port is used.

So far, the ID0 case was handled as an exception: each operation dealing
with the ID0 had to be handled differently. Except that this was done in
some places like removing the ID0, but not everywhere the list of local
addresses was iterated. This way of handling the ID0 is prone to bugs
and harder to maintain. Instead, the initial local address corresponding
to ID0 can be added to the list when a connection is created, and the
number of exceptions can be dramatically reduced, handling this case
like any others with existing local address. The existing exceptions are
going to be removed in the following patches.

Three new small ones are required:

- Not to match the ID0 entry when a new ID is required, and the address
  doesn't match, e.g. when an MP_JOIN is received for a local address
  that has not been announced.

- To ignore the local port when creating a subflow with the ID0: it is
  only for this new subflow, the ID0 entry doesn't have any.

- Not to remove the ID0 entry when destroying a subflow, or after having
  failed to create one: it is linked to the initial subflow, and only a
  RM_ADDR should remove it.

The main downside of this is that each connection will now have one
allocated entry added the list, possibly one more than before. But that
seems OK to do that with the userspace PM where the path management is
done per connection, with many Netlink messages sent back and forth.
Adding a few more bytes per connections on such setup seems acceptable.

Two cases are not handled, as they only affect the linked connection:
when the ID0 entry cannot be allocated, in memory pressure, and when the
userspace daemon already uses the ID0 before the "created" event.

Fixes: 4638de5aefe5 ("mptcp: handle local addrs announced by userspace PMs")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not supported: creating a subflow from any address (0.0.0.0) with the
ID0. Before, it only worked if the route was using the initial address.
v2:
 - List new exceptions in the commit message.
 - Handle local_addr_used with the ID0 case properly. (Sashiko)
 - Handle needs_id where the addrs don't match, but the IDs (0) does. (S)
v3:
 - Split local_addr_used case: that's fixing another commit.
 - Set port to 0 (msk) instead of adding exceptions in lookups.
v5:
 - Restore the needs_id exception, lost in v3. (Clashiko)
 - Don't remove the ID0 entry when destroying a subflow, or after having
   failed to create one. (Clashiko)
v6:
 - Accept a local port when creating a subflow with the ID0. (Clashiko,
   Sashiko)
 - Move the cases not handled to the commit message. (Clashiko)
---
 net/mptcp/pm.c           |  4 ++++
 net/mptcp/pm_userspace.c | 44 +++++++++++++++++++++++++++++++++++++++-----
 net/mptcp/protocol.h     |  1 +
 3 files changed, 44 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ba4de4a7fd2b..da92e8add689 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -551,6 +551,10 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
 	pr_debug("msk=%p, token=%u side=%d\n", msk, READ_ONCE(msk->token), server_side);
 
 	WRITE_ONCE(pm->server_side, server_side);
+
+	if (mptcp_pm_is_userspace(msk))
+		mptcp_pm_userspace_created(msk, ssk);
+
 	mptcp_event(MPTCP_EVENT_CREATED, msk, ssk, GFP_ATOMIC);
 }
 
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f335eef1d2c9..a3711f3a7143 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -27,6 +27,11 @@ void mptcp_userspace_pm_free_local_addr_list(struct mptcp_sock *msk)
 	}
 }
 
+static bool is_init_id0(struct mptcp_pm_addr_entry *entry)
+{
+	return entry->addr.id == 0 && entry->addr.port == 0;
+}
+
 static struct mptcp_pm_addr_entry *
 mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
 			       const struct mptcp_addr_info *addr)
@@ -68,7 +73,8 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
 		if (addr_match && entry->addr.id == 0 && needs_id)
 			entry->addr.id = e->addr.id;
-		id_match = (e->addr.id == entry->addr.id);
+		/* With needs_id, the ID is not known: only match the address */
+		id_match = needs_id ? addr_match : e->addr.id == entry->addr.id;
 		if (addr_match || id_match)
 			break;
 		__set_bit(e->addr.id, id_bitmap);
@@ -125,6 +131,10 @@ static int mptcp_userspace_pm_delete_local_addr(struct mptcp_sock *msk,
 	if (!entry)
 		return -EINVAL;
 
+	/* Linked to the initial subflow: only removed with RM_ADDR */
+	if (is_init_id0(entry))
+		return 0;
+
 	/* TODO: a refcount is needed because the entry can
 	 * be used multiple times (e.g. fullmesh mode).
 	 */
@@ -421,6 +431,14 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
+	local.addr = entry.addr;
+	local.flags = entry.flags;
+	local.ifindex = entry.ifindex;
+
+	/* The ID0 entry has no port: this one is only for the new subflow */
+	if (!entry.addr.id)
+		entry.addr.port = 0;
+
 	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 	if (err < 0) {
 		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
@@ -428,10 +446,6 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
-	local.addr = entry.addr;
-	local.flags = entry.flags;
-	local.ifindex = entry.ifindex;
-
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
@@ -713,6 +727,26 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 	return ret;
 }
 
+/* Add the initial local address (ID0) to the local list: easier that way */
+void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk)
+{
+	struct mptcp_pm_addr_entry *entry;
+
+	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
+	/* Fine not to handle the ID0 case in memory pressure */
+	if (!entry)
+		return;
+
+	memset(entry, 0, sizeof(*entry));
+	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
+	entry->addr.port = 0; /* msk port */
+
+	spin_lock_bh(&msk->pm.lock);
+	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
+	/* The initial address ID doesn't increment local_addr_used */
+	spin_unlock_bh(&msk->pm.lock);
+}
+
 static struct mptcp_pm_ops mptcp_pm_userspace = {
 	.get_local_id		= mptcp_pm_userspace_get_local_id,
 	.get_priority		= mptcp_pm_userspace_get_priority,
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..c66f21662128 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1282,6 +1282,7 @@ void __init mptcp_pm_userspace_register(void);
 void __init mptcp_pm_nl_init(void);
 void mptcp_pm_worker(struct mptcp_sock *msk);
 void __mptcp_pm_kernel_worker(struct mptcp_sock *msk);
+void mptcp_pm_userspace_created(struct mptcp_sock *msk, const struct sock *ssk);
 u8 mptcp_pm_get_endp_signal_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_subflow_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_laminar_max(const struct mptcp_sock *msk);

-- 
2.55.0

