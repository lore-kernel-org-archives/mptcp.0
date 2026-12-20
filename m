Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726404;
	b=mRSBwHoQkHbwIxy5gfem8BOkBus2pJhZeQRQC124rAA+lZN2TmIVt7EcUW34fMgFJZ/m
	 MtJeuC0VYxH8mBwrq90NPFqLx5srv6HNuY9q5giGShFeynRRrDxR6JemHcw9Wi3rx+gTN
	 clThbZCYyZDlMMIMPL0/TpLenqKrvV80AX/inkuLlw+2kdEDp3RtpMToGjSk4HCGlYHsU
	 qj4Dubp6YVNRRCW20e2K5LlUGEQB6+y3PxajuVOyZ+YFotjCMhsFfa1PJXbXLOvcDX/Je
	 27XB59FyFfAespf63lQPW11+rAWbTuHyAl4zUrtDAqpit1DS48JqzmPjp2TVT+LaGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=djEUpjBrUXi+hRozWepW8zvW7EIv8pS2XrcX96AJZ7E=;
	b=POohBlp281eDG1FRd6eWbrQ5LYqG9dY2Gm5913MC0aS9Y2fOw3rcPHPJWVBakw3o3DHK
	 hM/3z61PA+w59tiwvf5H2wdUCT5LTtwUX6mCh8RFCYpG+sI2OwZCDQaOj7fvDr5Bch5ya
	 9QgVutsSP10d8H+TQCHfkx7z5cMjR9p1GXGzGx9gK1Ighob4EmefCXsXVxOkyvRI8mnZ4
	 g0qtQAnDC24RwyKHbNWHRqUFgBKrl8Ffc5bbDRe+mEQ+pzMj1z4zJV43+qs1k7+uE6JsL
	 +QvqNBAUqfEND1U4DqyGde5m9LpIQ+FMex/tUeBbZNnjXavvaNdrL5fPWF72nTZAOgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc6G6W79;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B782E606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gc6G6W79
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E1A51F000D9;
	Sun, 20 Dec 2026 00:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797726404;
	bh=djEUpjBrUXi+hRozWepW8zvW7EIv8pS2XrcX96AJZ7E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gc6G6W79EyJ7667RRIdE1buRHkhHbD+7K7qj6igYD0sGBCY6Tm6Lo3ZoqvRJ9fCHp
	 3SUcJ6fFDamnc2B4dZTDa5hc+tk0Y3LvNIZmkPtls6vLM8iiw/Rz8sNv3jvZSEXo95
	 8pe5S4G+KiBykDZucNvoIeMr2p4/iRiSlPFjAt2sD0Vu8CLDY0v2hsln5nQQWTWr9I
	 ppgeELuSRWMuGGcf0BdXkuVqDl160kJJgVFJaUZ5ShbsauZq6wXe947LzmYnPIDihd
	 kprV9Mba8yyjyuT84M6K+j4kQKWhiRFR1XH/JNv2hdrr2D5WzteI+LT5mIDIlP7S1J
	 pve+oIBrrWAxw==
Message-ID: <sashiko-outbox-279958@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 6/6] selftests: mptcp: cover msg_zerocopy test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <718c01f21c9254dea9a03e54dcd6936b1147cf83.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
 <718c01f21c9254dea9a03e54dcd6936b1147cf83.1797725557.git.geliang@kernel.org>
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
Date: Sun, 20 Dec 2026 00:26:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: msg_zerocopy build rule omits LOCAL_HDRS and
  quiet wrappers
--

commit bbbd7188cc8c2409613a1dc3bb1d95403df37bf0
Author: Geliang Tang <geliang@kernel.org>

selftests: mptcp: cover msg_zerocopy test

This patch adds an MPTCP selftest wrapper for ../msg_zerocopy.sh and
updates the Makefile, config, and .gitignore to build and run
msg_zerocopy.

> diff --git a/tools/testing/selftests/net/mptcp/Makefile b/tools/testing/s=
elftests/net/mptcp/Makefile
> index 22ba0da2adb85..c23e364821949 100644
> --- a/tools/testing/selftests/net/mptcp/Makefile
> +++ b/tools/testing/selftests/net/mptcp/Makefile

[ ... ]

> @@ -32,8 +34,11 @@ TEST_FILES :=3D \
>  	settings \
>  # end of TEST_FILES
> =20
> -TEST_INCLUDES :=3D ../lib.sh $(wildcard ../lib/sh/*.sh)
> +TEST_INCLUDES :=3D ../lib.sh ../msg_zerocopy.sh $(wildcard ../lib/sh/*.s=
h)
> =20
>  EXTRA_CLEAN :=3D *.pcap
> =20
>  include ../../lib.mk
> +
> +$(OUTPUT)/msg_zerocopy: ../msg_zerocopy.c
> +	$(LINK.c) $^ $(LDLIBS) -o $@

[Severity: Low]
Should this rule depend on $(LOCAL_HDRS) and use the quiet-build wrappers
from tools/testing/selftests/lib.mk?

../msg_zerocopy.c includes kselftest.h, so omitting $(LOCAL_HDRS) leaves
$(OUTPUT)/msg_zerocopy stale across incremental builds when kselftest.h
changes.

Without $(call msg,CC,,$@) and $(Q), default quiet builds also print the
full compiler command instead of the standard CC summary line.  Adding
$(LOCAL_HDRS), $(call msg,CC,,$@), and $(Q)$(LINK.c) $< $(LDLIBS) -o $@
aligns this rule with lib.mk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797725557.gi=
t.geliang@kernel.org?part=3D6
