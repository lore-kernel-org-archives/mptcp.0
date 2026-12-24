Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110766;
	b=w54QEez+Zyxv3LWeuHgiuZ8F20k6+AyiDYxPsUOyFlQa75ASLZOHobGC+gjf/tMNS0hj
	 Q1ZyBuKrnZTKZLZ+0hZLvDxRw3yPubQQYUQCKeY9XO9uDTli/sKMF7h1hcq8TE5paKJwJ
	 Vsx81VT+ndHigaBsXMMiCEGpwfluzpPeONKtQuH25nuLOxD/LxKt2YxrBA/b1nCqzx6LV
	 hEVhaYZ+1YeGzHEZRr1HsLk4sJxFv6tqc7O+kjA2KlYZ2zJJGoqJw2MHb/KOcjb1hFPov
	 fqqTH7Lj1YOZeDgtzvmbrb9wCSOwCQ/VOZ3P/sQFBqgh9siWU++cXPuxr/LqVlAd3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110766;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KT2f3P1lEUcWeprPrZt+GGij0ht401MDQFO9/t5pcMU=;
	b=BrowF/SgzIFG6TZZDMRG3as1fsYAK6cWGXputNaNOEoLWqEWkkjY46A1En7cfo0Nx7DQ
	 5ieFi6HeKenXK5GZN8jwVlGlgQ9roZjcdFEqxUNUa4nE0/w54RYqh1sKsLXGdqc/4MLHA
	 azxFYEctgny1AcYTotcyvudZkfW24ML0grOBW6NDyBC8zNH/ztDMsc1XkeuTWN/SVOget
	 e2Ctsd0XFLcDpTMfN5DApnTZ7jaRQV+LsS/uu6sA8EK0sUTbLFEqc1vS7PrXz6vwkxJYw
	 UuZ16WvFjqc/eUhnvZai9N5p5kKgZ/S8Z4hnCEmHAwU8H944iFKkWcTbDGwRji73TZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kww7I0YX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C568D606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kww7I0YX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7B71F000D9;
	Thu, 24 Dec 2026 11:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110766;
	bh=KT2f3P1lEUcWeprPrZt+GGij0ht401MDQFO9/t5pcMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Kww7I0YX3wWCvDwwAwi06plzw5etfKM02yQYZZ41qlPALxGmNuijY3fIVlFlrfX2e
	 qM16VizhKrXlJ+yw2f9fcc8i5jfxDmueexAcUpIsslaFqD+RgpkeCHDZ9rmktY9cb8
	 95lpY+BPckhzxpxiFlJ1w743L1F7eCEXXnf6Z0qTkbUXlooAjkFtNUul8Gfw2ftOq/
	 JfPyTtZY0R2NM/Jgp7JthgUX3tVj4MWrtHo5Nym8dJtTla9Cs0roY2g+hgFrjz/cDV
	 gpWIvGv8eLEcCLZ2hG6/YgdfoClgPDF+0iU19doHtJOPSHADVLRA7wdl9iJ4BoSPu5
	 US/C7LhcPloXQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:01 +0100
Subject: [PATCH mptcp-next mptcp-net v9 08/19] mptcp: pm: kernel: use
 announced ID for initial addr:port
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-8-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2679; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=UI2FRYMt97nS/S1CR4f1ZhXaq06SnTX9S4hmm3p/vZA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/skpfTJet5mV+9t2rdpV568kdxfnPHhQ+lr7Vab38
 49CP+6md5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExE/Ssjw7wqA5v6Wxo7kzti
 pqZIPeqbwVjJ6ecpGGm+vknz8Pvlzxn+6U5adcp4mrXmUe+ljXd5fDf927a2djdj7OWDu34/3ro
 zjBcA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The initial address can also be announced with another port, and then
with its own ID. But when an MP_JOIN to this port was received, the ID 0
was used in the reply: the port was ignored when comparing the local
address with the initial one.

The other peer then links this subflow to the ID 0. When this address is
no longer announced, the RM_ADDR contains the ID from the ADD_ADDR,
which is not linked to any subflow: this one was not closed, on both
sides.

Instead, if the port is not the initial one, use the ID this address and
port have been announced with, if any. This is only for the in-kernel
PM: with the userspace one, the ID is already taken from the list of
local addresses.

This issue has been found by an AI code review agent (Clashiko). It can
be reproduced by adding a signal endpoint with the initial address and
another port, then removing it once the subflow to this port has been
created.

Fixes: 5bc56388c74f ("mptcp: add port number check for MP_JOIN")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: new, for a pre-existing issue found by Clashiko. For mptcp-next: not
    urgent.
---
 net/mptcp/pm.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 3ee5ee4edc9b..17b0c8a7efa2 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -195,6 +195,21 @@ bool mptcp_pm_announced_remove(struct mptcp_sock *msk,
 	return ret;
 }
 
+/* Return the ID announced with this specific address and port, 0 if none */
+static u8 mptcp_pm_announced_get_id(struct mptcp_sock *msk,
+				    const struct mptcp_addr_info *addr)
+{
+	struct mptcp_pm_add_addr *entry;
+	u8 id;
+
+	spin_lock_bh(&msk->pm.lock);
+	entry = mptcp_pm_announced_lookup(msk, addr);
+	id = entry ? entry->addr.id : 0;
+	spin_unlock_bh(&msk->pm.lock);
+
+	return id;
+}
+
 bool mptcp_pm_announced_has_ssk(struct mptcp_sock *msk, const struct sock *ssk)
 {
 	struct mptcp_pm_add_addr *entry;
@@ -1062,8 +1077,12 @@ int mptcp_pm_get_local_id(struct mptcp_sock *msk, struct sock_common *skc)
 	mptcp_local_address((struct sock_common *)msk, &msk_local);
 	mptcp_local_address((struct sock_common *)skc, &skc_local.addr);
 	if (mptcp_addresses_equal(&msk_local, &skc_local.addr, false) &&
-	    !mptcp_pm_is_userspace(msk))
+	    !mptcp_pm_is_userspace(msk)) {
+		/* Could be announced with another port, and so another ID */
+		if (skc_local.addr.port != msk_local.port)
+			return mptcp_pm_announced_get_id(msk, &skc_local.addr);
 		return 0;
+	}
 
 	skc_local.addr.id = 0;
 	skc_local.flags = MPTCP_PM_ADDR_FLAG_IMPLICIT;

-- 
2.55.0

