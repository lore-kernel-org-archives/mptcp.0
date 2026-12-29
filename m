Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546066;
	b=lSJRSILKNP7EgBxoEAa9uXk7YbvCO/t6k2YpEc8UnngcWD4huHvuUL10SJyXOhNBL87S
	 wPf/lkMkJKgv1OXGGlok65tk5J4AmUzyRW8+hapMz7MqGThVfJDrLqz7ppieqAVWf9O6G
	 KdnpJE7c9OdVdLsPU+EbOtRxt+6fLCkZnkoqHeyajuQfxFqXznDYTvSPngJzx59dQpRJB
	 uttLKdCEA0Iq6XrqDyhktQPQrBzLaBcfurLNRtBCvTExcAcuXv6N70hxFFWsCsekJMgbV
	 9Hr1aqWMrwQCcYTbruDeyTCSBzy/Hk1M/Ihq/wsIlMSRqh+IvrMX3sOUdhsE7mYIi3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546066;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7q24IBW+V98EG35Auz0TqZQJPhD57JDJ7w4bTqI0TKA=;
	b=yzmYvoL1Skt5pUuAGgmzU9JKfho24HieGcM6NWZSM6dA+f4hOveEEVzo7zRt/6mOu766
	 9A0eUDvKA0eaHXAI7vYH5zi213ZFOQQR00SsVQU3kzFJOgqarDOTg5EorQNxsU73FFJy2
	 a1VYNil8ODAzU0q7Cnkz9CQqZczCs+P5JHzboZvCFT9A8a5kcqaD2jSCPHHePcbrvMRCh
	 cGawOxVUTiFV9ywU06I6soA2UCBHEqCY5vPU7WTNsNW/QyXZbIDVhjXxKJlTdk3t82xqR
	 8HDTAetSM8aGsleWmH2MSwvGm/SfvME4RHm0beb9BtHpghEA878QWyTZTj72wdZ5r2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKM+vByh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D540E606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKM+vByh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DDF81F000D9;
	Tue, 29 Dec 2026 12:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546066;
	bh=7q24IBW+V98EG35Auz0TqZQJPhD57JDJ7w4bTqI0TKA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lKM+vByhVTV9UCo9mGcs5wCbNk/1Nfi+cJJ8cJh1e5uzA3b+aAtIH1Hd9dZzEyJcq
	 1CJKyfiaKW1s6ry0SBCsC/lr2c5wM4MLjydm1sNIsReDljefREEyCOTHc6Z5EMMSen
	 Hw/BuaNL0MDB+/yQAYMUuS8I9019TVdavkc3LPxTjcaqTRpavZGqB2QDSzqI/Ua7cv
	 wzEbjDMSlP5530QugKjDOij5+S9WZNtuDET1Mqpu78uAE2npP7onmNidbKMZAXVsRB
	 5fTnqUXMc9DyXCL3s/S5G9RRtuOISbZHJgpRddZF61uyXQmGbnMK6pIvFnTC/mSboI
	 VTS1mF/h8BTHA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:06 +0100
Subject: [PATCH mptcp-net v10 01/19] mptcp: pm: userspace: lookup: match
 port in priority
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-1-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3898; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2HScO9iSwBjnhjo2zl03F84t5SLuhsXrNSl5joiUUZM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNFzXrWq66cFlj0tXMyMPWr4PrszeziKds/6fF29tst
 bH2S867jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIlE1DAyLFJIfDtHcMlsbo3N
 gjyVKdaxCwWnlszpnZTiP1ebsXI5B8P/2NnLY0O5LNY5fzZf0HjzTXvX0ug1EpoXun8fmLRzx5Z
 oDgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In the local address list, there can be entries with the port set to 0
-- i.e. no specific port, like for the initial subflow -- and others
with a specific port.

When performing a lookup, it is important to compare the ports to pick
the right entry: when a specific port is given, then try to match it
first. If no match is found, try to find entries with the port set to 0.

We need to handle the case where a subflow got created without forcing
the source port: we used the same ID as another entry, and we still need
to match it, even if here the source port is likely not the same as the
msk one (or a subflow attached to the same ID), but that's OK.

When a new entry is needed for an address used by the kernel, e.g. for a
subflow created from any address (0.0.0.0), or when an MP_JOIN is
received, it should no longer be linked to a specific port: the next
subflow using the same address, but another port, would otherwise get
another ID. This is what is done with the in-kernel PM as well. After
that, the userspace daemon cannot use this address with another ID,
except with a specific port, as it was already the case after an MP_JOIN
to the initial port.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Pre-existing, not fixed here: the entry is removed when a subflow
creation fails, even if it was used before: see a following patch.
Until the next patch, an MP_JOIN to an address only known with another
port is refused if the ID0 has been linked to the wrong address: not a
new issue, that's already the case with unknown addresses.
Not handled: MPTCP_PM_CMD_SET_FLAGS without a local port is ambiguous
when the same address is also used with a port, and another ID.
The port can be cleared without the lock: the list is checked again when
adding the new entry.
- v3: new (Sashiko)
- v4: avoid 2 loops (Geliang)
- v5: moved first, for the bisection. (Sashiko)
- v9: no port for the entries added by the kernel, not to use a new ID
  for each subflow. (Clashiko)
---
 net/mptcp/pm_userspace.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f723a134356f..bd19e3d64157 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -31,13 +31,19 @@ static struct mptcp_pm_addr_entry *
 mptcp_userspace_pm_lookup_addr(struct mptcp_sock *msk,
 			       const struct mptcp_addr_info *addr)
 {
-	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_pm_addr_entry *entry, *wildcard = NULL;
 
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (mptcp_addresses_equal(&entry->addr, addr, false))
-			return entry;
+		if (mptcp_addresses_equal(&entry->addr, addr, false)) {
+			if (addr->port == entry->addr.port)
+				return entry;
+
+			if (!wildcard && (!addr->port || !entry->addr.port))
+				wildcard = entry;
+		}
 	}
-	return NULL;
+
+	return wildcard;
 }
 
 static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
@@ -143,8 +149,6 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
 static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 					   struct mptcp_pm_addr_entry *skc)
 {
-	__be16 msk_sport =  ((struct inet_sock *)
-			     inet_sk((struct sock *)msk))->inet_sport;
 	struct mptcp_pm_addr_entry *entry;
 	int id;
 
@@ -156,8 +160,8 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 	if (id != -1)
 		return id;
 
-	if (skc->addr.port == msk_sport)
-		skc->addr.port = 0;
+	/* Same ID for all the subflows using this address */
+	skc->addr.port = 0;
 
 	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
 }

-- 
2.55.0

