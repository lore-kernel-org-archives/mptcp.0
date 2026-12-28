Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453019;
	b=KIjW5Xk1ZBsi7foh7/GYmK9g8KhBUQDt7FwAYG5VD9QJ1rMqHKz01SIBnNt0UMJL+ENB
	 FGY6fs+BByWFYshw+ozqonG4ZWYvGIAIWRGNh04INhrj2VkOXlgHo8uU7opDn68vgtBa0
	 lYVNOCOrBM12h0DBfAu/LJ2QcSOvQI1qdmpjgd+JIGXcx5Bx55jnHG2e1mBqX0FMSPck2
	 LUpgqia6YpiXmVTZ4bvFZCro+62SNTZAVwEcpdoF2DftLxdc1nJX6PaYzSd6eDGd2wS++
	 5YTkzXsiVCaAORGuRUvW+QP81u1oOYcK1B6e8ENab6vIcDdAAgOlQvUkT59M9yVkJZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=FqmIEySg7F0XHkoFjuH7fwgige9dYQFTcqgnl8zh11w=;
	b=ciYmqWDXUtV5L+HdJVRSosO07i7F2erBgJejG0XlROdIGaFE9OjkIYTBs9eBri9M9LMN
	 HJfFasaqKARhTHOmTQurDrjjKRbP8HzZs0+I9Zd2AapUHab/0znYe0oO/qNQC0jd0H5CP
	 6ULP/OodVYqnscKnMKFs63A9/5noo7fHvfWQJaqnnunnKpe+wj941/EiWIrvxgkCv5+/5
	 kOGSDxls9l5Aow+O5mMOvC+C70KKR6PUi/9ceAWcV0sBAlaDXmUG9ZVJlZ1IfDWyKGZnQ
	 tTkiAj1KavhjVEfDYHCuLex9JwTsx61dNYCqJBm7Malk5nJHaFIcEDyYl3QC91kR7Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkC42lDB;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66E3606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkC42lDB
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95302c86c24so656961485a.0
        for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 02:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453018; x=1799057818; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FqmIEySg7F0XHkoFjuH7fwgige9dYQFTcqgnl8zh11w=;
        b=rkC42lDBRJj62SRA3Ne1D+3aUGxWxEhM0Uov/cwUF43WMTj7AsTQS8yIh7wJlyfLje
         em0lcx7qxX+lH5m3i82y/mx+9rWuxYuwjm7e9eJcGe0hYGiE1IQx6fBh9rCTmIzm9qkG
         SKUDBi+jH0j3ja5U27EbtAdZZBIVsldIZ363FYCRuj18aWvW9h1gZXsfCTWFFR0hTO6H
         yAmhZPlQvHfJy1f04lARNr/0ywoMPperoAFg2Oi3p+caLDO4xc5GIKeiGTREenmMrZcT
         BYgKU3MID68wCJL3S2Th+tIkrhL3N9ecT+xQ40uVpINneQhk111EwaVj/FQyAWREbHRN
         Lmeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453018; x=1799057818;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqmIEySg7F0XHkoFjuH7fwgige9dYQFTcqgnl8zh11w=;
        b=vgbah/j9Ats8Wh6RYEWOj4UmPFvc7+pKiK3c9WG27AOUyNt++nLlLjku/y1j7kCZhT
         XIqMYuWE7gMy1DmyLw/Uswfg72Z71+x2mma/+aai4fHQh+Xtz3BVf5QLuCnJv8QVJ/X6
         kc3EMGUyq/4U/OiLExSHtDsr8L3jotNjK6mfHdUJcjpNjAKdK3EkT2wQ7MkTNAZwyZ0O
         hIak3qH1Mj0aVhvnH7rlXBHU5PHJoJDwsE4GSGX9VNKtBsabcThYB1Ue9WlfzVhrekNJ
         V2+tO5kirB/Zebx82pky+BIvQNZ/N9Vtxc5aL4oaYGRxwf4c0DyGc3ubzhsOLbQzT5uZ
         kS1A==
X-Gm-Message-State: AB4q+uGK0KV1cZWVjkqqdtb3RT4lr8W98I1fg1wewvLnLkN4DKu4/Rxr
	2em5DeS6oMZ6LamKBmXagDfZ3gQ5pA0Lw36LMfBHwTniwx7Cuc2m3f7Ei9ErWrk=
X-Gm-Gg: AZFdTZdCidDSREqisAVpR1VJaxtFUJRrFDwJIFYaC+OBFl4C9e0nWLTVQdMpKc4tsSD
	+Mpojbv8H2+afJUtvpv0hywzNEunEsZzGJ5Mkfe9ZjsZX6E8FgTsdUPd63+FyPY3Zw/8u1b4EUV
	6GfadfJzl/69/eXW+hbDmo//yM2u55AvL/m+4pI0q7jO+Hi7CL2bCJOtN2WeX3PI2YROwVCPIUH
	it766ZhnB3XVGXk8to8hf3lkkOjXPZD/ABE98g6C5jLEAGLQMtuQrF4AnRXeVse4rRI6b3umKgt
	gniN6y08mwP7WedRYMw2gylInYfBk2RtQbL4iN8ssnzyGTf/Krh8Vr0sA0arcT4KzabiZNSqAsF
	uItc76MBXiAlyZSJbWAdPGRbmvXbTWRcEewojj7L+Fkz3TdQ2XOdKZ6Iyg6hx9WkgpmbjFuE14u
	Z1zj2v6XfebADFRM5i+5XM6mCmPXqcaI567EvZhKFl8L61g8i/Ce7HlFVuRZChiwoSnH1fYb6O7
	o69qqXqnPpWwaDVvDhVfTb15NkRTtNimnDSYL8Dd2UxcOYfiywwAE+9sOFCxOLM95HIIUT/1qqG
	0YHiv7MHZ2Z9CLuHRFVHz35HqCSNJ7DL6dJ8SDHH4D4Qe91tzuT5NGz4fQqqyffp
X-Received: by 2002:a05:620a:2946:b0:951:66e2:4ab5 with SMTP id af79cd13be357-9562983ebf7mr3629722585a.3.1798453017565;
        Mon, 28 Dec 2026 02:16:57 -0800 (PST)
Received: from github.com ([172.208.58.228])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9659dc0e2d7sm92816585a.42.2026.12.28.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:16:57 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Minghui Zhang <zhangminghui01@kylinos.cn>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261228091507.92230-1-zhangminghui01@kylinos.cn>
References: <20261228091507.92230-1-zhangminghui01@kylinos.cn>
Subject: Re: [PATCH mptcp-net] mptcp: reset sendmsg info when switching
 subflows
Message-ID: <49b24157-3ce6-9b77-5b3d-910e0954ca21@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Mon, 28 Dec 2026 10:16:56 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Minghui,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-loss(5) regression:sched-mem-pressure =
regression:sched-rr regression:sched-serverlim(3) validation:sched-loss(2) =
=E2=9A=A0=EF=B8=8F  (6 improvements, 129 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/522662=
95002

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/51e01d877698
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1255181


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
