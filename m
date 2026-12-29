Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546070;
	b=OCTNdRlOYhZc0PdVG69u2CzqtmspqcxlAEEy79Dkyw5isgl575FtALIrtTd9ClaPZOzp
	 /z/mTaqz8QWnl4TG2SeCViNnU7RJvBxD/ytNaAHH3u1Oze63Fdzp5R5cXrDImZ5Ddaqqy
	 tF0ShRr3It1WuqRI1JtzbLuCpLnGS0BthFHXHzrMELfjwam+8eaxrwdg22mgcQ2eSsZnX
	 yt4yOEQeXQ1IQ4sJ6fsZSZrmEPgoIakD9T74GdEeo/Wo2d9/uPTPabLURikXJfiINZrxf
	 24rSvHzARv4vGqO1rYFRpRhz/QY9KqACF+P1HUsDOXX2wvQxqDrdUPYyIw8NLzlbwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546070;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wBpJ0hAzDeVl6tXUDc+COX8q47e071YWULnkMhtIA8I=;
	b=eXt3cXOfd755we/qwxwSuaf6rbFWAI6irJ/TFAvesrE8FVOJuTo0jtnFPwZOsZBNaIO3
	 iampH02i26PA68WfJt0BaJJZLkV7MGwDgMJ/wENnSRMjL3kVANXX1GKJrrod6nvTRQvYM
	 NZWH69APsvzd9b5atrGbunt5cMZUh+gAms6cOGsvDbDeacanVEvAuqBZPplI6IOOi2drZ
	 a5f9WXgCLrPaoLGVj6CFnzNz5y3HbYQY9V4f5+V2Yp1p60jGV460++Q6/7q2MfD19LE+o
	 +IqBxFAyr6wpEP0fAlzDeKyz7y2+wd1wDm4H4LdS0g39C4JiQ2jzjqcyKsfBqm2m9vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfs0vBQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E39606A686
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hfs0vBQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4921F000D9;
	Tue, 29 Dec 2026 12:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546069;
	bh=wBpJ0hAzDeVl6tXUDc+COX8q47e071YWULnkMhtIA8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hfs0vBQrTacmEDYJ04hIB4hs+NN+vs2rCAI6lqgkLX4wyU6kg//neAa2EocxlwDgU
	 ZM2rJ9W26o5znfEsOKxg+oK7fB4ca0v8pApF3QyJ5/U+I1mtVY7ctx1+iD961nVb02
	 sRA3T4a2Q73HIh5co1g9+mr02J4f/5btaj2Qe5vivEuxJhaI/Te49qeT9q2VHSgFTt
	 INyGHs7UohSYV4VJTLIbGAgLArf0jLEVtFH5v7tu0R4iVYhB1pYOzB/HHWgV29nGUy
	 Df/CXi6NTfv+ix7DFoaudKO0k522zEQYY6c2eCMo95W4+Ig3kOq8w6zEbE/gaqc03u
	 PpvySVyz4k4kg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:10 +0100
Subject: [PATCH mptcp-net v10 05/19] mptcp: pm: userspace: ID0 is not part
 of local_addr_used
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-5-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3925; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=0evqrH4V4FBJa5RRJA9ON/IrayLQmLEsXGP/2KfQuc4=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF7XVZO6ZsmtZI1ve8XPHF59NZFsnL7M99Qlf0OlO/
 nO5p27t6yhlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIgSUjw7Svh/K062d2ZqQL
 augJv7eZs/C04uKrJ9ans1k4HjwUzMfwP+Bvt9WM60mvXCbXnjWw+/Bu+Y6/ij+P2toFr5PiFz6
 ZxwMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The PM's local_addr_used counter should not take into account the ID0,
similar to what is done with the in-kernel PM.

The ID0 entry added when the connection is created is not counted, and
it is not removed when a subflow is destroyed. When the same entry, i.e.
without a specific port, is added later on -- e.g. when a new subflow is
created with the ID0, but the initial entry could not be allocated, or
has been removed, as allowed by the next commit -- do not increment the
counter either.

The same helper can then be used to add all the entries, including the
first one. On top of being simpler, the initial address is no longer
added a second time when the userspace daemon did not wait for the
"created" event, and has already added this address with another ID:
with two entries, removing the ID0 would also drop the announcement
linked to the other one, once handled like the other IDs in the next
commit.

Fixes: 77e4b94a3de6 ("mptcp: update userspace pm infos")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Not fixed here: no decrement when an entry is removed with
MPTCP_PM_CMD_REMOVE: pre-existing, fixed by a following patch.
Not handled: contradictory requests from the daemon, e.g. the initial
address added with another ID before the "created" event, then the ID0
used with another address.
v3:
 - split from patch 1.
 - do the same check when incrementing it to avoid a "leak". (Sashiko)
 - use a new dedicated helper, clearer.
v4: move to one line when declaring is_init_id0. (Geliang)
v5: no deletion part: ID0 entries are no longer deleted there.
    (Clashiko)
v6: clarify that an ID0 entry with a port is counted. (Clashiko)
v9: use the same helper to add the initial ID0 entry, not to add an
    address twice. (Clashiko)
---
 net/mptcp/pm_userspace.c | 29 ++++++++---------------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index 786aacecfc82..35bcbd2deef7 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -105,7 +105,9 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 
 		e->addr.id = id;
 		list_add_tail_rcu(&e->list, &msk->pm.userspace_pm_local_addr_list);
-		msk->pm.local_addr_used++;
+		/* The initial ID0 is not counted, like with the in-kernel PM */
+		if (!is_init_id0(e))
+			msk->pm.local_addr_used++;
 		ret = e->addr.id;
 	} else if (addr_match && id_match) {
 		ret = entry->addr.id;
@@ -728,28 +730,13 @@ int mptcp_userspace_pm_get_addr(u8 id, struct mptcp_pm_addr_entry *addr,
 /* Add the initial local address (ID0) to the local list: easier that way */
 void mptcp_pm_userspace_add_id0(struct mptcp_sock *msk, const struct sock *ssk)
 {
-	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_pm_addr_entry entry = { 0 };
 
-	spin_lock_bh(&msk->pm.lock);
+	mptcp_local_address((struct sock_common *)ssk, &entry.addr);
+	entry.addr.port = 0; /* msk port */
 
-	/* The userspace daemon might have already added an ID0 entry */
-	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
-		goto out;
-
-	/* Fine not to handle the ID0 case in memory pressure */
-	entry = sock_kmalloc((struct sock *)msk, sizeof(*entry), GFP_ATOMIC);
-	if (!entry)
-		goto out;
-
-	memset(entry, 0, sizeof(*entry));
-	mptcp_local_address((struct sock_common *)ssk, &entry->addr);
-	entry->addr.port = 0; /* msk port */
-
-	/* The initial address ID doesn't increment local_addr_used */
-	list_add_tail_rcu(&entry->list, &msk->pm.userspace_pm_local_addr_list);
-
-out:
-	spin_unlock_bh(&msk->pm.lock);
+	/* Errors are fine: already added by the daemon, or no memory */
+	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
 }
 
 static struct mptcp_pm_ops mptcp_pm_userspace = {

-- 
2.55.0

