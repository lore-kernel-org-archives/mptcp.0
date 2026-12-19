Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677842;
	b=rK/7/zlUPsYwtVsiLTF8N7tMGB0Q4K703rCSzyhjZr8ltxkul0xH56fYa4Dz1psDWqFM
	 CEX2OUrHk3LLT8vy9Uy+5yPGcj7CHrQ8JpVuaV3phL7YCqQFuYSg6RJ4tUkmSRUmPsg90
	 u87ih6Km48Riqy2OK2aD0gy4gBE4E3r8YKqz6L+n/uwl5KiAaQmLBLeMeS3yzaUq3Lu4b
	 ARvxb6vuZtpK4oua8X1PyBUsFDG7w1NqnEX8Iwf5KO7MpJDII/gragttgXmZqUoC7TznJ
	 eWGUSLSFAAL42ICdqkmfmPBTVO9j07JaTij6Vv+EzbWm2ADRUM+sPsV76TMP+Lla32A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
	b=Hf/uk0eHKDFBy0Srf8mRd/5uO/mTSztWk9zpw5w7jA46EDYQnThjNW4YlyhAsaqJhptc
	 oUbPoMaMLWdvJhTNA5g0Z1yX8KiUY38bmzyskYUfY8CW3gO/mqgy1MOAVJdMjS714Rnsg
	 VwzdDZqp3OaY+5VECbSjXveL9mXs7vwjIBi4xRiv3FwKKM6hHMAGJiaYu0h7XcLtaMB1x
	 8P+/pg74jY9N/xnEndy3QoXhpgnTwINd4LeGPDxvs03RYrEMtZ4nSlWDyyXUiDsQiIpLD
	 AuYMRDEo40blcWvBrrxCrQW6BtRyPh+MCJbUBF6PdZH/UpXFLobt4cv7dgrR65RVt/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lRjpt4/m";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AA1606A32F
	for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 10:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8AA1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRjpt4/m
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3185382a12.3
        for <mptcp@lists.linux.dev>; Sat, 19 Dec 2026 02:57:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677840; cv=none;
        d=google.com; s=arc-20260327;
        b=B7Vm3gOi6ULHLy+0sS31mlZKts0uV41E3im5xatdLU6gWxRUYwPb3IocTp+qPWl0jt
         BBiMPEfe16Xj/TBuQOUe1vvyXfLKBdVoNpzrEe2tQOQTgLZM5S+8YDdI3fuTKJJPSOwz
         CGKgwcwDquvZJIqFxbJx2/xlIykSi1r93wWrm/E60q/T3mGOZzZSGB8mS5OodOycLt6j
         FVgWuxhxk7JUiWGRgENysZ5Gl1nlnc+xhN2Yp2lFRhDqHDM10GnYJR8wOUnmHaNaRlSk
         iWLU5BJPhRW98JkPazADJlPtVmJ3sDEH2tLGnHX98hjvDvKzkxCIbmUtrfwKgXM+6Kpp
         D5Pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        fh=zgh2Cmft3McTTvIJSkHUwraScC92r8nFEc7cCHRtudg=;
        b=quy7F0aFzp2Dkoe5FSHWJrZR2uLVBmLuHRpEqjFQBV89vDZhN44WKcXsDm9qj9Ke8E
         RBVVrQ/XBtAwU5C5O8gkryaKP7qIFVF8bKkLhPt3TJApEwnvVWJdOE0jWMmhppIgukJh
         tRUumFoj0EwU7yaJGUSuW8KLb4oQw1CTqek5SlsK3p/tR4DuR4hD8y7IPY60aCaHt0T4
         VsP666yzXLRAbwoc3R8kV0XaE6C2hODeqC3vuVStrRz85SgHizf0r+AFaDUcBCJKP9+h
         Io1X0/Ahq+xj4lHJjFY79rRbZ2M5/V1odn+mGA3+vUfKuqJXBOL6oNtwz2RqsEjXRsE9
         0x/A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677840; x=1798282640; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        b=lRjpt4/mZi25H3J4g3jSNHQ5marrYLdvueqbTI+lbgSNIxk1MLoWQtga5Rljp92jrs
         /TW6lsKFX/8g2BHxMYSCdgLvJk5REdvmpGpkkKrmcb+alqsqyTb/1V76YvEeOEuwh77O
         8vSIgjY7UIgTPwBbzhNl6PJIVXcwXGqVfdwYabSyJL3OoBC2dW+pFQG+qBfNe5/ieGLQ
         rW1B+74NsDWQ9bBYepxnDGiKX+S9svWoEqHnEfLdlc+0ugGmsaRWtr8ln60PrVCfj1zs
         eCJNNKFG1poPLhlORsqunyJrQfqgnKPKW18q8zwiryoRJhXLtJpWbOZK3I7Ztb+a93E6
         dAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677840; x=1798282640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXIaHqE04swzCSIe9XZK7GrldJ3kWEs1PngSuv6qSKk=;
        b=VRyKq5ny3z5FWBkVan2S63BG5QBsZxrRsGby5NMJFFGJ7jv3yZoQ5quxj1v3qNzSgb
         aGcSTjSmz8WqiFwARk1a3im0ZV6jk99S0Fr3Ckae9zWDrLIxgdVfy+e+5XrJ5NZIqphk
         KC2B6LS9kl8S9Ky4VPuq6OeoKktWU8pc1IB9rX3KiLNkHt0cSoK0G7ilcCNOLFR6PJ82
         UBQSUPdCk1aWIvsjFW6RXJiUQdHD0kZsFnp3i7wokQIHn1h0NvElJ+52x0956BYhHxU9
         bol7YrQuc3Skds/DxdFjSDZEY7NfoueDV8Q2/iLxauiribjzCqehxqi764KV8FTwfkjc
         KP2Q==
X-Forwarded-Encrypted: i=1; AL+hErHto7PNhJuW2p5bosT/xl7fwPs4SnSKSKh0Dq/9L4B5FRxtaMF/DS+fABHFkUctzs519iRFTA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4YjGv3h1n+JtYlz3DNUigTq5JTrL+cH08aYT4OogRTotpQZ0N
	dX/iwHLO5kidrOX7ga2g4M6mk2xs69U9QieXONllO6Sn+ITTc4aZPFRCX6tPLFbC5q5lWBKubOh
	RF4+6qv4ikLjq4JQzQf0O8mLrtpLRCfY=
X-Gm-Gg: AZFdTZc/3I0sV9OrDSKe/5Yfi4kWhXVBqeBJgS2gvXIftVoe6dprv9+oXL0nSB7FFro
	7hv99+TmiCBnAUTQgl5dYTM05LleL2TkMQ7bLOOHetrRPj0oJJjeaXc+KxxIYTFtsRab4nzIoTl
	aUmJNoIo4erzvHh+ofjwwqxa5ioal1SgYrJNtS8glPxGDadGaoc86+YnGlyZJI7x8+z2ihg6eF3
	JLGH1qYy7uKBZcUmJG8knAb1gOx0BRuV3Xg3Vh+QHw5RTCz6yAYVqabPhkSym7scjntYB5jT4pd
	F9hqfXmfX88Q0qTHIlrjmyonEwdRTu4j4RKyEjogHIeMSdi5e6V11+qwsXUHY19ajGuV7F8xIFg
	ZEVscvt1zAThLa/ZjFlk90JwA+fzzlE4IS8SP8iM2AjY91EzGV0xx4mat+KW5szytwCAJMaXOVJ
	bRldtjWAc=
X-Received: by 2002:a05:6402:28c5:b0:6cd:f3b2:8e21 with SMTP id
 4fb4d7f45d1cf-6ce6543ababmr529119a12.38.1797677840075; Sat, 19 Dec 2026
 02:57:20 -0800 (PST)
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com> <179753701737.3303.12472617319776034737@kernel.org>
In-Reply-To: <179753701737.3303.12472617319776034737@kernel.org>
From: Matt McKeever <matthewmckeever767@gmail.com>
Date: Sat, 19 Dec 2026 05:56:44 -0500
X-Gm-Features: Aa3M54qJC6YVNOT2Wz2NBjDeeCtwBJzGxkPbeXTRIZKdAdLWkfx7Ayiza4eL6wY
Message-ID: <CAHemDTtj8uAZgykBxhkwKCPQdQcxdAGau_wXRdT1GA==bDSBLQ@mail.gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
To: netdev-bot+sinfo@kernel.org
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, dcaratti@redhat.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:50=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Resending in plain text, since my earlier reply was HTML and did not
reach the lists.

Discovered using static analysis and developed a reproducer with a
KASAN crash. I have discussed the bug privately with the maintainers
and Matthieu confirmed it on his end, and he requested I send the patch
publicly. Let me know if you need anything else!

Best,
Matt
