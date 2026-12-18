Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616779;
	b=I0X+9IDvHeKQqwPnAUpPxXBbTSvEsoHRP5Y0XxA6oJ9R2Lz1LseY1KaV5Ku2+v92wlgu
	 MOalJX+CRgkeiIeqz7D9jdgvsYEOPkvqUcamjhnQztsCxIp9T20Pm9xBy9BUov+1WcqpY
	 UlyG7jxGti+8tpH+wJ9gUdrHZ8cmEz6nUibSeOpPrz+1KtjTRgPbsAAyZNwKJfGfOUUYR
	 cEmniqlfGCQzLIAxkmmpNuwwWU88sYUJrZjZ7DVrt9Dgm/WL3vvJfJBJ7G9UwMjuLvOEs
	 GstC6N/SxNTPTZo0uoAY1mTjjx/q1gKaR3bmX2cFzQom6kluJ9yvtUvdnq0DQFSNYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616779;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pHHh4V1Ae8OYR1NivNOv4jTkRx5NKGY9hGnYwQsW5E8=;
	b=vnLm4slxJ9hhW8YGp8l2dAQ5LoFgpOt4wcK78V+QOY7Efs0rwos4RQXAJuGpOSTnkUCx
	 dCgpzZFYP1J5+sD+W3PkktV3KcTCRRXHmHqgceQxvBAiJ4G94GcwSbjhVHX5OpNzjvqhq
	 lNM38ceQpuP8/UCdQQpwZptf2QR9FErX0u1lBKdYvmdFznnP+ksLtjUdw41a5hpQwizkx
	 JMZMeAMZaswp1Qi1RCVQu3V/tuZpqHHgU4TMQIlQAOhsFWb9S/Sq2yZUazfiHOX1HEAR+
	 JSFxnt/cw7sCjQBNIH2lQy8Ptgn/frJluh7cwJtFSBXDrK0X3tKqmt6RKyeho2xD5lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYCia6kq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB9F606A337
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYCia6kq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4768E1F000D9;
	Fri, 18 Dec 2026 17:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616778;
	bh=pHHh4V1Ae8OYR1NivNOv4jTkRx5NKGY9hGnYwQsW5E8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KYCia6kqhjrkT6tpVGM3Lq79lERv5Ewz3Rd32OxFZhNQXLqQ03/RM5/oAVXRXUgN/
	 5XfOadwmQkIeIX3CMiu2xOccWaARm81IY5uiDWBkxQrg/QmdhgsybJkAwtija2WQwX
	 dZ1+w/hjvd59WWEm1TQQymXUUcYvvArbATPbAMWCgFwsUnVfIIHHE2tKQGpATAtI3w
	 1PnnSrWDDTKD4yq1kjPl8gk/NopfxvX8LiMrwQrMX5qXR1AJ4omnScn2fMOYn+Mm8D
	 /vrrtANPvfJjCO5ExcHXFeA0Q8nK/6gUyTKOe6kC5s3m0DLWmqgWjc/yuDFbP+8Sc1
	 kFkhsmpI9gTEQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:14 +0100
Subject: [PATCH mptcp-net v6 01/15] mptcp: pm: userspace: lookup: match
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-1-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2138; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=jiiXCnGoMx39oWHIi0WIP1i0rOeSpYEZH25XtrjwTeg=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS2rdXIKNNk07XFUYEDCdfcLOtORF57vfKa18unYZ4
 +bDepI7O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZyciXDf7/XzgWznFbPPFyk
 OvvnJrlCDmXjA8+u8VxPfnw7RF0hT42RYRn7ysOTZBZZ3ki3OPtstkJbMod62UOGVqsp85edvtz
 7kB0A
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
creation fails, even if it was used before: see a following patch.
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

