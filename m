Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201502;
	b=xmLIEk37f5IsMMVhD9D7xPOWwrwBFpGehUXCZ5LWEFgcGpT0SK48mC4fqiToMAwXPM7S
	 WMrwYa6y44VBRdxn55i+htTIbJTAoum4cPu+UDUvTHvjNSnUIRhb6QGkljgJl53LtomwN
	 KHyrKmk7CI7H+bj63pU+sLfX2EuOXOoHUP0Rnc5ZrUu2fxPg+F0LrjtVD4Kw1iYE1AqWC
	 z+tGyc9htdYPPjNAnePEIPxMIG7KgMds3u6fn0OCzFrJx1FTToeG4db+8mm+PtvLVSxr0
	 NikcmJFQuCaXWf314LDSoCYVHFOIKj3AbP6bgp3z8gsxYK8eE4Gj0D2XO/OLiOnGHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201502;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Y4MkCbdRuGACU7RDEemuFWIv6Gb345/cvJqws6KtGRc=;
	b=lZAa9mZTnF09LPq5OK3ZfeaBsVY/InN8tRH5VIB7Icin47qEEJ64IH3LUGqNTyu4MKil
	 XHmHsbxjky6ts37ssYGMBuSpVRa8ylNYd7fuJSqyRBstEKeX5VKpQrOcuiO2eMisxwVOg
	 ohU2FiBHrZAND5lW0s23ZMMk9RcRqffLZS+ahiYzrazb7bxupR3SVkPgbgk+N06Vj1spi
	 s4ZdZCY12L6M8sijOu0C0drAYRhryfk0IEGxJM1oAfXZmMqbXr4dpjlptuG3bEl2wagUf
	 lyEaSmafwrQvLOhwXsBZKvPOC3kMUcBpK78S/BQOYmEyrzNzQJtffFd/yiu8qiPyZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqsAwQ+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FDB606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqsAwQ+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533B91F000DB;
	Fri, 25 Dec 2026 12:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201501;
	bh=Y4MkCbdRuGACU7RDEemuFWIv6Gb345/cvJqws6KtGRc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hqsAwQ+C7M4qw00/yeF5/8bRYDxX2wbkirzvOSGVIx/vJ5PKor10SMgy4Flu/rD6Y
	 0nEe0ThEsM7T7LwjcNY+c5SWeRpyZSPugEY947z2PoIEyXiAyH7IxgeeMOLeWHkoKu
	 J0QVQRFnDnhdqykXHjHOEiq6BmyqBYhnT7Z4qsPKJHIyI+l7Hbfvi6InSgt7KNbNW2
	 IWyD5sPpmKRld4ByYRKIysrKtyKan/8yGQZG+vdKUnN2s88KRcl+HeAK7NGQkL+CYO
	 Kl2eNSCelBOmmLTzOPzwvD2Skpsw13UBlQ8j4Vfgvj06yR5VA5oIxAy8zZSGEWkU9U
	 lML65gzfoINIA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:23 +0100
Subject: [PATCH mptcp-net v3 19/19] mptcp: pm: kernel: laminar: set ID 0 if
 needed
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-19-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4123; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=nFLV4KtKYYYDhkv1y3BTWpVZXRaGDf+kvO7ryxD+oJo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1Ero+6ng9t7zAfipff4+ov1Da81i/4F1XG95dzD5y5
 sdTtaQJHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMRKGf4n2q72arjnp7X2Sbl
 70vWCMj4Pqw4mqBw/2bdjNIQK4O2h4wMf18pvA/r5/vSNa3jy+3fr30WBW8JPfTqYmGfkttqlUx
 mNgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The address used by the initial subflow always has the ID 0, even if it
is linked to an endpoint, with another ID. When this subflow is closed,
and this endpoint has the 'laminar' flag, it can be used again to create
a subflow to an address announced by the other peer. But this was done
with the ID of the endpoint.

The other peer then sees the same address with two different IDs, and
this subflow is not closed when the endpoint is removed, because the ID
0 is used there. Set the ID 0, similar to what is done with the other
types of endpoints.

This endpoint is recognised thanks to mpc_endpoint_id, but it might not
be set yet:

- When an endpoint is added, it is only set after having added this
  endpoint to the list: an ADD_ADDR can be handled in between.

- With only 'laminar' endpoints, it is only set when receiving the first
  ADD_ADDR: if the initial subflow has been closed before, its address
  has been cleared, and no endpoint was found.

Set it here if needed, using the address kept by the MPTCP socket, but
not if this endpoint has already been used with its own ID: this ID has
to be kept, to close all its subflows when this endpoint is removed.

This issue was found by an AI code review agent (Sashiko), and can be
reproduced: the new subflow has the ID 1, and it stays established after
having removed the endpoint. The two cases where mpc_endpoint_id is not
set have been found by another one (Clashiko), and reproduced as well,
with a delay added when adding an endpoint for the race.

Fixes: 539f6b9de39e ("mptcp: pm: in-kernel: add laminar endpoints")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v3: set mpc_endpoint_id if it was not set yet. (Clashiko)

Note (Clashiko): mpc_endpoint_id was not reset on disconnect either.
This is not new, and fixed by a new patch in this series: "mptcp: pm:
reset MPC endpoint ID on disconnect".

Note (Clashiko): a 'laminar' endpoint with a port cannot be used, and
prevents the use of the next ones. This is not new, and fixed by a patch
for mptcp-next: "mptcp: pm: kernel: laminar: skip endp with a port".
---
 net/mptcp/pm_kernel.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 4b450f543bde..13fff8672670 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -534,6 +534,7 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 	struct mptcp_subflow_context *subflow;
 	struct sock *sk = (struct sock *)msk;
 	struct mptcp_pm_addr_entry *entry;
+	struct mptcp_addr_info mpc_addr;
 	struct mptcp_pm_local *local;
 	int found = 0;
 
@@ -552,6 +553,9 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		__set_bit(subflow_get_local_id(subflow), unavail_id);
 	}
 
+	mptcp_local_address((struct sock_common *)msk, &mpc_addr);
+	mpc_addr.port = 0; /* entries for ID0 don't have a specific port */
+
 	rcu_read_lock();
 	list_for_each_entry_rcu(entry, &pernet->endp_list, list) {
 		if (!(entry->flags & MPTCP_PM_ADDR_FLAG_LAMINAR))
@@ -560,6 +564,13 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		if (!mptcp_pm_addr_families_match(sk, &entry->addr, remote))
 			continue;
 
+		/* might not be set yet: new endp, or initial subflow closed */
+		if (test_bit(entry->addr.id, msk->pm.id_avail_bitmap) &&
+		    !test_bit(entry->addr.id, unavail_id) &&
+		    mptcp_addresses_equal(&entry->addr, &mpc_addr,
+					  entry->addr.port))
+			msk->mpc_endpoint_id = entry->addr.id;
+
 		if (test_bit(mptcp_endp_get_local_id(msk, &entry->addr),
 			     unavail_id))
 			continue;
@@ -575,6 +586,10 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		    local->addr.id != msk->mpc_endpoint_id)
 			msk->pm.local_addr_used++;
 
+		/* Special case for ID0: set the correct ID */
+		if (local->addr.id == msk->mpc_endpoint_id)
+			local->addr.id = 0;
+
 		msk->pm.extra_subflows++;
 		found = 1;
 		break;

-- 
2.55.0

