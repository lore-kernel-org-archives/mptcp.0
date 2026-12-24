Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110762;
	b=DfwJ08OEZlJTL03kN1g2K3vR+5fvvCYlB7UNs6L/CcbAgef1p5zD+LpBmaSvJLDXYGzW
	 Vggf4I/zKutEU0/6ZWreLsDVWLG0SuWDmr/0sf//V318dA/bBAU+R1rSNq5jJNWPOBu6t
	 lB5xNw1bkWm1a+h5qOPQARdTIZw3dwbChfdFQ1HwDPvoRxKtKL4i8S6R3vTD1AvV0uQzy
	 QMG0ioel0pwk3ieKUxR0+bzWU0NPHl9oMUdpzR2gCMhVmkT+WZFetXr8y+KqxSLAh/7Zx
	 /Gnxi7x+dWD7naC0JjqmGijDCuMSNQrHFxD+rvrVeVxE2DMCRPW0q09Kv/4kpntDQmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110762;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DKcShvX0//esu5vpg3lCh7Q5d9c2rp8PW1HSePperj8=;
	b=u5xExB+kmdfTF/ikDAGy7gZpXKYF3EeQWGXVe9I6BItCZv0Q34VtqUlL884cirR9xfy2
	 rySCWlCRCKjzGoVjBVyiAXJ3czycb1ueq58RHLGZ8lJqXmu2LNe7sHT2JA/GejnEJYNKn
	 mSZkRUmvZ8KhDopn8RtfkdsXYlE7BCRZ0nfx2doSwqCuxjAzpQXxx7KLSpKZK46VCAzH4
	 tBFL9HRIypCbknIrv4JapD/Q/Mth58O737qW/Tb8MvNo03uHFktkn/EOsFhhhNhKSyA/3
	 2QzuCNbFpmzk/c7VWehvSs5K/UctRUhazMrBM0HAB8tzdkqcRhs5yJXTaH7syhUBvuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhROytJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A2C606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhROytJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528801F000D9;
	Thu, 24 Dec 2026 11:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110761;
	bh=DKcShvX0//esu5vpg3lCh7Q5d9c2rp8PW1HSePperj8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZhROytJ8aaOrbJbPyLz57FKzixzA5/mjcYMioNVWYhAhiBSOQuAFEVEw7unpN03Ap
	 iKtEq1JgFoNePYmFsvi6I71kZMZ9OLegPBTFFoyf48GnFqESQMU8oGYj3nq5Y2K/0x
	 +MkOa/dgNxN17D+o35N4sG5ovTj5pljdamxjWelbGyyqo/lEX+HivSOo6Xnm+cLXrW
	 o64iOrZit0ng3bFvF/KpR7fc1ksK53kaMoclGmVevOS8bUGJ/a7uuXHzuXFi8o2fgx
	 89WDRuN4C1IEoCdY9S+nhApXgG9IWENzhqVRcfBJJ100IASXBSYDaeNBuFIiH/i1Io
	 +I4xY0jMhP8Ow==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:11:55 +0100
Subject: [PATCH mptcp-net v9 02/19] mptcp: pm: userspace: properly handle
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-2-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9081; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=koJiLxS4Ex4jzoOkQ8Rs1kpvjfLasCsyJXUFfS6j3Qk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/kkJfBd2OXC8rWD/lLcLqjfFyeywOrB/5srZD7RyJ
 OTv1k7b01HKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjARKUWG/5EbzQT4mlNKNr2K
 +PiUzXTH7g2r7yzxkqmt0uyx+dN3eQ/D/+RSs7ne14zyHpnq5Ye4VGq/EvvLIGmbWdK8zSiZt2Y
 /CwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In MPTCP, the local address and port used by the initial subflow have
the ID "0". It means that when this address and port are used for some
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
  failed to create one: it is usually linked to the initial subflow, and
  only MPTCP_PM_CMD_REMOVE should remove it. An ID0 entry added back by
  the userspace daemon is then also kept in these cases.

The main downside of this is that each connection will now have one
allocated entry added to the list, possibly one more than before. But
that seems OK to do that with the userspace PM where the path management
is done per connection, with many Netlink messages sent back and forth.
Adding a few more bytes per connection on such setup seems acceptable.

The initial address is now handled like the other ones, with a few
changes visible to the userspace daemon:

- Without a specific port, it can no longer be used with another ID.

- With the ID0 entry in the list, the ID0 can no longer be used with
  another address, or with any address (0.0.0.0). Before, the latter
  only worked if the route was using the initial address, or one already
  in the list.

- Marking the initial subflow as backup, with MPTCP_PM_CMD_SET_FLAGS,
  also applies to the next subflows using the same address, if they are
  created by the other peer, or from any address (0.0.0.0).

If the userspace daemon did not wait for the "created" event, and has
already added an ID0 entry, this one is kept. The case where the entry
cannot be allocated, in memory pressure, is not handled, as it only
affects the linked connection.

Fixes: 4638de5aefe5 ("mptcp: handle local addrs announced by userspace PMs")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not handled: contradictory requests from the daemon, e.g. a new subflow
with the ID0, but from a port already linked to another ID.
The backup flag is linked to the address, like with the other entries:
it is modified even if no MP_PRIO can be sent, and an error is returned.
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
v7:
 - No second ID0 entry if the userspace daemon already added one before
   the "created" event. (Clashiko, Sashiko)
 - Describe the changes visible to the userspace daemon.
v9:
 - Describe what happens when using the ID0 with another address.
   (Clashiko)
 - Rename the new helper, to be able to use it in another case later.
---
 net/mptcp/pm.c           |  4 ++++
 net/mptcp/pm_userspace.c | 51 +++++++++++++++++++++++++++++++++++++++++++-----
 net/mptcp/protocol.h     |  1 +
 3 files changed, 51 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index d23589ba4f94..4e9a1a20c497 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -545,6 +545,10 @@ void mptcp_pm_new_connection(struct mptcp_sock *msk, const struct sock *ssk, int
 	pr_debug("msk=%p, token=%u side=%d\n", msk, READ_ONCE(msk->token), server_side);
 
 	WRITE_ONCE(pm->server_side, server_side);
+
+	if (mptcp_pm_is_userspace(msk))
+		mptcp_pm_userspace_add_id0(msk, ssk);
+
 	mptcp_event(MPTCP_EVENT_CREATED, msk, ssk, GFP_ATOMIC);
 }
 
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index bd19e3d64157..621e8d0f867d 100644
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
@@ -419,6 +429,14 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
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
@@ -426,10 +444,6 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 		goto create_err;
 	}
 
-	local.addr = entry.addr;
-	local.flags = entry.flags;
-	local.ifindex = entry.ifindex;
-
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
@@ -711,6 +725,33 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 	return ret;
 }
 
+/* Add the initial local address (ID0) to the local list: easier that way */
+void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
+{
+	struct mptcp_pm_addr_entry *entry;
+
+	spin_lock_bh(&msk->pm.lock);
+
+	/* The userspace daemon might have already added an ID0 entry */
+	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
+		goto out;
+
+	/* Fine not to handle the ID0 case in memory pressure */
+	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
+	if (!entry)
+		goto out;
+
+	memset(entry, 0, sizeof(*entry));
+	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
+	entry->addr.port = 0; /* msk port */
+
+	/* The initial address ID doesn't increment local_addr_used */
+	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
+
+out:
+	spin_unlock_bh(&msk->pm.lock);
+}
+
 static struct mptcp_pm_ops mptcp_pm_userspace = {
 	.get_local_id		= mptcp_pm_userspace_get_local_id,
 	.get_priority		= mptcp_pm_userspace_get_priority,
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 0c41ebb0e402..305c8f8eaa08 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1282,6 +1282,7 @@ void __init mptcp_pm_userspace_register(void);
 void __init mptcp_pm_nl_init(void);
 void mptcp_pm_worker(struct mptcp_sock *msk);
 void __mptcp_pm_kernel_worker(struct mptcp_sock *msk);
+void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk);
 u8 mptcp_pm_get_endp_signal_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_subflow_max(const struct mptcp_sock *msk);
 u8 mptcp_pm_get_endp_laminar_max(const struct mptcp_sock *msk);

-- 
2.55.0

