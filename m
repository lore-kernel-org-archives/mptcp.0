Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421199;
	b=zaNiCmastO5Q1bAKOLI8up9IPpmqA0pgFID2VlFEeKSKJYw3bZe8zWfao/gSbp0yS/E7
	 Z792Ty44rLjeXsDUbUMnKSZEeIPfBdNUHKTOQIS4Uo7ydf9C2+C0gzsYhYpg89MCpJTww
	 R5fXqU6/LJLoVZgtChK4iCFSXnd6JpANg++Lwb7KuVOIHX423CToLqpWogwOijdadaQz5
	 2zzX4OFuq3zUknLYM51yXOFyHKWLC4rGI1uava2zeTeBkOWkkegIzeV2BSEvN/do06hA4
	 yvlUfrsxgYCh7P6yNATxCl3zG+d1urt8f6Ocym3WaNfxxJNexSVG5sdJKHAr5kjf7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421199;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EeCN1lRnqtWNN8VHcGG0aVfMdo+EQJBnVuHlwXAOVGM=;
	b=yWKewkj1pNZxEUKdHoWyykBS5pXfFkwLYNRc7jJDRUfRkzciHEcgjHpT8Da9nyQwvMPj
	 Itx+5+FoLTDwgdEvxVg9NCrXteEmjmJTf9Udba58PDT43VXpFAECTHDL8hZwTHZd0abLc
	 LEXpeyfg5CfqTRo21iv56B25XK+1xQgPrVdaa6kVKdAfw5Hm/XqK3OTJOPEyL58zCcRIm
	 hvWh4CRaJ6I1uOmr3zzSgmsjQ2qWrZP0gVes9E6tnIwm4FuzZoWwvgbES/LPX5YjWbHfN
	 kg18YHrN13XMtGuYMujlagFf4QNQZ8K+C0pCl2rf0a1hgz3q8Mm+1ODpnpkjAgZoaPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrLmypNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10B8606A321
	for <mptcp@lists.linux.dev>; Wed, 16 Dec 2026 11:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrLmypNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F071F01562;
	Wed, 16 Dec 2026 11:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421198;
	bh=EeCN1lRnqtWNN8VHcGG0aVfMdo+EQJBnVuHlwXAOVGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GrLmypNHaa1hGre2DV5ltZlni0pr2W0KSooPfTruRq7uDCIr+Q2UjN2QL4npcWC0i
	 I2EJEB8qhBm7rfjWH/AFbh2GU/KQSd1iuJ8q7R+6pGUi9eswZFvBwjDXVKeIFY3qrX
	 iAJTaCAB/P3x21rnHPZWzJGAekak6LSIo4yzuukKw6bsCL4jMIaDzlJBQzQvBVYD8j
	 PyJYsNc3GWP0DDlhhX4RVBH2vyxXYK4P+5ifqKji9H4tzXvLlay5KAyK+vzfaVlt+X
	 GzgH8bTAGQmHwTumDCLHetV8o5zEDhJRk8avxiDP40y9IhaRav9jYP+oHkZnuovsYn
	 YKXatzcB6sv5w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 16 Dec 2026 12:39:39 +0100
Subject: [PATCH mptcp-net v5 01/12] mptcp: pm: userspace: lookup: match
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
Message-Id: <20261216-mptcp-pm-userspace-id0-case-v5-1-df1a58dd66f9@kernel.org>
References: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
In-Reply-To: <20261216-mptcp-pm-userspace-id0-case-v5-0-df1a58dd66f9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2221; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=8owrEJeqWjPLXeh45zRlVGyegWllWyFXxp2w0N8Fwlg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKVKtrUE56uXnY0dYroytYbvT3bZRI/Wz0TtlHIVDuiG
 23XWW3VUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJE7jxkZll1adWLXVGmmhMIb
 Nislcx//fXz223SZc6enWrbN2XH1EDvDH44GduUDE09PXyq4y+WDc2Vf2c3HPxdZq+Vc7ze93nV
 Jix8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

In the local address list, there can be entries with the port set to 0
-- corresponding to the source port used by the initial subflow -- and
others with a specific port.

When performing a lookup, it is important to compare the ports to pick
the right entry: when a specific port is given, then try to match it
first. If no match is found, try to find entries with the port set to 0.

We need to handle the case where a subflow got created without forcing
the source port: we used the same ID as another entry, and we still need
to match it, even if here the source port is likely not the same as the
msk one (or a subflow attached to the same ID), but that's OK.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
sashiko: check the next patches before pointing at existing issues.
Pre-existing, not fixed here: the entry is removed when a subflow
creation fails, even if it was used before. Geliang's series drops
this removal: https://lore.kernel.org/cover.1782513313.git.tanggeliang@kylinos.cn
- v3: new (Sashiko)
- v4: avoid 2 loops (Geliang)
- v5: moved first, for the bisection. (Sashiko)
---
 net/mptcp/pm_userspace.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f723a134356f..f335eef1d2c9 100644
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

-- 
2.55.0

