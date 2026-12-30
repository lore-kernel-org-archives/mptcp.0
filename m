Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656597;
	b=ErZ6Y+gtGE4Wt1cjSVZUyDwzkqpYrywUV2I0NP/s/QEVewTcLk0t+9er8eTfs2Z1auih
	 d9r1ZaWr/2U5YWPR/KnxjAxsblx+ScsAB4gtQXp7mEFLH/lQyguf8aLDnItAeIGkVqbrH
	 sQweJgrojlJSSk8dq+Dl9CJqAB+XoA4x5TK7LQ6hJZiEk5FgOd13Ku4UCtB7fLE9KspIA
	 Kb9YenE+clhr/8zEsC5Vunptz2ASPyIz0/sr+n6XENX1kENRQbzqcxfXMmBqGBCmRK31A
	 LP4Q8hWZ1pSYfVzxV0uJ5sbT22uuIUqbthHH16acUTQGjcW744VT7NLNfW6VP+S6GBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656597;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FmLj5UT2JM2/ZuBxz3IAWLaVkqomDO2vk3UzUTMnuLE=;
	b=GdI+FfKyRNR+X5o88MpiNW7dUA65nbJKdzoq7+4RtayepZm3OvR4JRSNqsPwg5uSGOiI
	 MZIa0DtGPfL9AS2Kv46OHkM2qkBFVuJcjIXsPo3YOvLWE30bXJHaNameVFbEMkv0L2q7o
	 HtHKpnJr/HcsKmfVetLuBM8166kNKbm/gmC65w75Sp0W0Pr/3ZpoTSDqi/YY29pWmnLQg
	 00cydAv5lHIiugNSnfGn4P+YAdihbYFipCLvTphx7k22bCi/uiAgRiD66NMqyGYZoV/oH
	 z8/ACt0lSFwR4wb5W3UlxVUDoSiN0vaUhsCzmMJ6lAAQglkDwf2znyhusYsln/55luQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu9uC4EV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD6E606A688
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu9uC4EV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E5F1F000E4;
	Wed, 30 Dec 2026 18:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656597;
	bh=FmLj5UT2JM2/ZuBxz3IAWLaVkqomDO2vk3UzUTMnuLE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lu9uC4EVt1W3iUKCRpTilQUMo8aErMS4IhbkXJd/L1c+vpic/FsfLZkA8Ac3Eu/SB
	 ojKTfGoQnu8pmzkxbt0mcBfMBdYaXdu5Ygu9QsvVIzJiiSJDDg3iSahKKspyx6jBGP
	 vUZIWPpkl0TOvl3anyrF2RXZ50DoN3Oun5tfIsnTDM11oTLHIyBPc2pI9yvsiS0cQ+
	 BHuKymDhJMONeOY6W7qebEM1youCXUIrCa9a5QWtgTg034YnKs/j/IxrCRJRu0sFx4
	 4xxihjCZ91BLhHJ2k2ZLbKv/ptTLFfbdViOIhin0bai6En8ltV+ZQ3mAMRSGLKFmmH
	 3xB2CqUQwidUg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:34 +0100
Subject: [PATCH mptcp-net v11 01/21] mptcp: pm: userspace: lookup: match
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-1-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4892; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=YxL3I/jT36UI9+NMHf5WSqOgh9hVTZpz2Oo4UC0xuac=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg9z2ic4paZprvJqN67TJspLD07/or194uW71/VVT1
 htF3Ew/0VHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjCR32sYGRb5qpt02Wc37Xv1
 cPq71ld9R9MU/Je8/qO7/W2XQVx67HpGhneqypdWStVxq8tO6miyXyq6IvDTaVNtKcXExz6SSnb
 GbAA=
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

The lookup and the creation of this new entry are now done with the same
lock: an entry with a specific port, added by the userspace daemon in
between, would otherwise be ignored. The ID of the new entry is not
known yet, it should then not be compared with the other ones: the
MP_JOIN was refused when the ID 0 was linked to another address.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Pre-existing, not fixed here: the entry is removed when a subflow
creation fails, even if it was used before: see a following patch.
Not handled: MPTCP_PM_CMD_SET_FLAGS without a local port is ambiguous
when the same address is also used with a port, and another ID.
- v3: new (Sashiko)
- v4: avoid 2 loops (Geliang)
- v5: moved first, for the bisection. (Sashiko)
- v9: no port for the entries added by the kernel, not to use a new ID
  for each subflow. (Clashiko)
- v11: same lock for the lookup and the new entry, whose ID is no longer
  compared with the ones of the other entries. (Clashiko, Sashiko)
---
 net/mptcp/pm_userspace.c | 46 +++++++++++++++++++++++-----------------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index ca501078ace7..76aed0340d24 100644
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
@@ -58,11 +64,21 @@ static int mptcp_userspace_pm_append_new_local_addr(struct mptcp_sock *msk,
 		ret = -EINVAL;
 		goto append_err;
 	}
+
+	if (needs_id) {
+		e = mptcp_userspace_pm_lookup_addr(msk, &entry->addr);
+		if (e) {
+			ret = e->addr.id;
+			goto append_err;
+		}
+
+		/* Same ID for all the subflows using this address */
+		entry->addr.port = 0;
+	}
+
 	mptcp_for_each_userspace_pm_addr(msk, e) {
 		addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);
-		if (addr_match && entry->addr.id == 0 && needs_id)
-			entry->addr.id = e->addr.id;
-		id_match = (e->addr.id == entry->addr.id);
+		id_match = !needs_id && e->addr.id == entry->addr.id;
 		if (addr_match || id_match)
 			break;
 		__set_bit(e->addr.id, id_bitmap);
@@ -143,22 +159,6 @@ mptcp_userspace_pm_lookup_addr_by_id(struct mptcp_sock *msk, unsigned int id)
 static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
 					   struct mptcp_pm_addr_entry *skc)
 {
-	__be16 msk_sport =  ((struct inet_sock *)
-			     inet_sk((struct sock *)msk))->inet_sport;
-	struct mptcp_pm_addr_entry *entry;
-	int id;
-
-	spin_lock_bh(&msk->pm.lock);
-	entry = mptcp_userspace_pm_lookup_addr(msk, &skc->addr);
-	id = entry ? entry->addr.id : -1;
-	spin_unlock_bh(&msk->pm.lock);
-
-	if (id != -1)
-		return id;
-
-	if (skc->addr.port == msk_sport)
-		skc->addr.port = 0;
-
 	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
 }
 

-- 
2.55.0

