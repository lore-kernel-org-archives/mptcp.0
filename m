Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262787;
	b=vE+I4tz2ZyDhM33S8DEno0/LhKDWnyB9Y13cAPr4c/d8ub6OgZtD3TDSAzGbKr4BWlKr
	 IR1S31cYgoLcc7gSP2s+mMikgeqF7FWQ5epbRtboEzJLwIB03Yo8rDDBJ2WEBtHKN2JU+
	 bX/8IrwGtl05gW6lPQwp3RXeQ7ja2Ojwdnumk3LJDSbM4sjoASRnHEFqfFRnchajtHvYS
	 gBHtaR4NJjIWuJiEonaqoMAwEBPHc6aj8j3O/1SQeZ/frSTRrPJprGhylTUbVnHDIhir6
	 EhJhv1PjkVwv5R4GXoT8HJHWz0EDXOOBPlUBYatb4SyQ9pRPA5kyYF9sl9VgSfJOK2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RJkVN1nKm3L59ZzrMI+AlUiesO4HBzLZ2brWL5ekSHc=;
	b=4gSRDYODA3fC8USxvi9yIo3/uK8G0FmkxKXyx637wvi7TXSLBhM77o4gzWvfZUToLlCf
	 jzImeXwpIcT9N5965A91Jp2hCBVrYp6JwN/to8e1iio1DvccR1FIaIGz6GNR0DjtRJNgm
	 4fqpWCTnlChW9XKFG2CtI8TiYRwWuB/RN4nzp4k79opq2EFFw67ecRyR6ramSPQUw4MA2
	 6ewwLVcFoypmycD3qJg/57kCPem+Z5Kf+zltEh7/neVoQZ7jH9YAkswNCSt1cS1JI/43w
	 +HE6EqBrGWtRJEDLF+TRzJCFOblh3ElaY80PDFXfsZbRI/00ddS7+hB2rpBJC+HLqyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0dJyZy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C42606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 05:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0dJyZy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D7951F000D9;
	Sat, 26 Dec 2026 05:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798262786;
	bh=RJkVN1nKm3L59ZzrMI+AlUiesO4HBzLZ2brWL5ekSHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0dJyZy17jrj4KJKxg/wGColKxxQVYJefB9ob+fwjfONutPF5+jRgfb4hAseQa0i5
	 EKsYJ5aYqjaQWCfidGVtZj/TYkDu1ZzfSUS1izEqpyMDhna7v4YOtT1XXCJ4Yq2a0m
	 lJ2fTCAWaoDI3dmQZDD5SUmdsjnoleZ18DQ35doNtjqToJu0QkEmrwshatJ6/pYcA+
	 eTidYP/WIi6UsqGjkjPXnDQbA1FZEZAx7o85T4hKVHzB8qzxq1n8Hbe3hoojzEDMn9
	 UlVXC8SSbZZgCGdqmcmhC+ADmPsOl2mgOh6PRytRu8WGHL3P30NREJm+0+hgMCAt0T
	 lBdX845knuyaw==
Message-ID: <sashiko-outbox-288662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone()
 result in __skb_tstamp_tx()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher S M Hall" <christopher.s.hall@intel.com>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com>
 <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 05:26:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: false NULL-deref claim and wrong Fixes tag in
  __skb_tstamp_tx()
--

commit 61832be51e88a82d6dd3a4574c3b2ff9905ad7c1
Author: Christopher S M Hall <christopher.s.hall@intel.com>

> net: skbuff: Check skb_clone() result in __skb_tstamp_tx()
>
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
>
> Check that skb is non-NULL before calling skb_orphan_frags_rx().
>
> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with =
TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>

[Severity: Low]
Does skb_orphan_frags_rx() actually dereference a NULL skb?

skb_orphan_frags_rx() calls skb_zcopy(skb) first, which already checks
whether skb is non-NULL before reading skb_shinfo(skb), and returns 0
when skb_zcopy() returns NULL.  When skb_clone() fails, __skb_tstamp_tx()
already falls through to the existing if (!skb) return; check.

Since this makes no functional change and 50749f2dd685 ("tcp/udp: Fix
memleaks of sk and zerocopy skbs with TX timestamp.") did not introduce a
NULL pointer dereference, the Fixes: tag queues this for -stable
unnecessarily.  Should the patch be dropped, or the Fixes: tag removed?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-auxclock_v=
3_netnext-v1-0-c90526c21bd4@intel.com?part=3D1
