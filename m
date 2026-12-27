Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798411030;
	b=kYOnzWTUpXrvSIHWMKIgigsBRD3DN2hXGCmhdIP+jL2YmVX7dXjNgIRXr5dbZtnYQs3C
	 KV5SL8Mc9ihLNlFsr0ygrerkqMH8O2LEOTHj6mjm/iZYPpZEegq0+ABIszcZ1+dg1lgpp
	 Fv4ddgvSsGG3tfzTakpALKgiqaMoS8auyTgXhJbbL1qsowlLEaeKLK+gOcFyGHWKLvdaO
	 Bl3wh6uLAjXZR4SzyS5oWr4cTdZ6IaE1WH5WsMiKiJfwjoP94+G8spNiskOp8h0DN0PQK
	 5xYQt9lN1fKM6j2nYrVew770W/+6jYqlMw6Tdn4nn5acybZZ7LHFLMOrn2zl0OCqzAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798411030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=mT08ZGRPlNNFHCF/6LPWNYx7PW+6O+n7YwDaqpu1f+g=;
	b=jCvYbhABi2576a4k+5Xk1Ed3UEIf1+bpFKUt3T3q0Fsc3Q/zjAtFOrZlneml3Gh9VxjY
	 0bfLUzEis26Y6iMNLSD9tsSqWPKo7PI3c056lwgK83ij3o0JOxT1KzHUORnxAP1FmrdKq
	 POBL7lXC3tqaJ05FN7G59cTRBcqm/MnOowxJBZruaJ6B7F2kJZ6zw2/uMSbvHPOEd4AW9
	 SL1lJGUjM6grBXEUiVuEXxKd72UOjOvXyZtCWp/P7KHt53UrHxVSgijleIq3tJy9UmkeO
	 8Y+PubUwMKdhXICY2/bzUo8qdrkaiT2/S3bSxcnissfIhRdWOADWbyHWb8hr89sd4SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h/FTtF5Y";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D9C606A31F
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 22:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h/FTtF5Y
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-866668b9765so2284765a34.3
        for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 14:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798411029; x=1799015829; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mT08ZGRPlNNFHCF/6LPWNYx7PW+6O+n7YwDaqpu1f+g=;
        b=h/FTtF5Y059ghQCmWgl+m12LxRfZxK0rOYtve7hPOt/W8Jl64zfCJsGa4DKSdPifrg
         f5o9lDq/66HPljESpJLfknJgkwiJ/etNhv3iSyWur7xyb/7EhkoCGluC89eLy8Ub3jng
         R6qMoP/2EMGgZA/bOvMBy1EBPXREPFqpYDGlNIv+oAlXNiTtPimW+GOK0kFcWz2Uvz1J
         ntelgPSBdrdB9qKxLvL+bNBNEsVDsQxtvtQjBavPocPGAUGLLc3HjVmQ2B2Po6g/vQJB
         H6j/sraI7g3GqEap2Hkmky04+v8UztB8sIGilManY69eRtCqd0sL7XfQ84296dS1VFYC
         Ke5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798411029; x=1799015829;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mT08ZGRPlNNFHCF/6LPWNYx7PW+6O+n7YwDaqpu1f+g=;
        b=qO6anr0HMtobzkYiD94N+SBvCaRsxJ8UI3BKtsiegvwpZ9IV5hz8+9lUOLldkbBinx
         b7noXoy5wIvtbGNYt4chuEcTNpRJEn/qv8nKyy2LEVkNBmr6OxZ0oHc6zlnFSNrdagZF
         mP45RpUEvgwxEYPiB5kZdQqsE1trBWLaXXGW05LROyFmJ/hq47oAiIacgduLJuFLk+48
         /C2C9gircwfszrOGpp11B7FxeEBxVnI6TTOWA0/Li+8TYxPyUFAEUD+Y0rGWDdGbHy0c
         AjJgUqIJmiDQYXjwPgKy9YAdJWrmXamexma3rITtakYlqUebwK0m/DjAHOmPe2i/Q8kd
         /6xw==
X-Gm-Message-State: AB4q+uHrb+dzS0PFWwZA9wjRwJe2zmzF+DYfvWRTkFIsbBlaIRzwWb0b
	1uGJNXlC1ebiBujvRqU4KhJf7vaemmGofTKIrSepeL91rXuie2nUPC2Ql8Sq
X-Gm-Gg: AZFdTZdVuM1z4mqmt+BgnoFASNELUNuQYl5RXdIdynRsvLecF7HUmlSPkrzidaCnYvh
	ZPFhw1ybm/3Sd/p/wI8SoFyy9um9p5mu1XqeY+bJj8+izGcp3ahVzJGeNWzrfzgtnh0YBys27Rx
	bytzBwNmcVDwY93IxAQ+P7lwP266UBQyPk5cFISdbowQsq/MwBgwiUZqmHnq+J/PzyTKipFjNHX
	j04IoHMB40FET+wqJ83L0qP6P1FLYIMaogEFM+GVtjlmRIdJNernAjK/VXD7AeDLzMCH0FlRZsK
	CQmR2BGinSx+FDqcDYGdE7DjX1zqOyJQVNp3jodOSGNJlZjso1Tt5XW2MNVNxkFiwRDO+/AxjKQ
	X9K8Aow3JJK/7323dN4e2OLLQFSnbI3KUMD1iSkO4GedvxP3SB981bNMzSaDXx638PjM9z2VR9h
	vJ0yCnolcFRjIir0SzLPr/FEoyE+H/86BwuuZQZVJYS0rL5kFqwAC2OFCw0tSFwEvNg8izLx5V9
	5F/9EdsETV7Dl8dYZP4RXMoacciF9UaPkySzSFfdy9+1WsSfwi4sg0eZH4U8GNj0NNOM59xyy+S
	V0Wjp39TbdX/iR8LUWBp4oX7u+xEXCM8gUl5q0I0XskrECjQ8SCz2tlDcBYY2Tlru4EV5fCbC9S
	/Lw3UFHY=
X-Received: by 2002:a05:6830:3114:b0:866:8b36:99b3 with SMTP id 46e09a7af769-8668b36ad62mr15436662a34.22.1798411028710;
        Sun, 27 Dec 2026 14:37:08 -0800 (PST)
Received: from github.com ([52.154.20.35])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffdf8sm25668402a34.1.2026.12.27.14.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:37:07 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Luciano Nery <luciano@lucianonery.dev>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261227213640.1851610-1-luciano@lucianonery.dev>
References: <20261227213640.1851610-1-luciano@lucianonery.dev>
Subject: Re: [PATCH mptcp-net] mptcp: diag: fix listeners missing from the
 dump
Message-ID: <c4707bcc-44d0-aea8-6f0e-50a530705730@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 27 Dec 2026 22:37:06 +0000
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

Hi Luciano,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-baseline(2) regression:sched-bbr(5) =
regression:sched-serverlim(3) regression:sched-weak-secondary(5) =
validation:sched-loss(2) =E2=9A=A0=EF=B8=8F  (3 improvements, 129 new =
outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next=
/actions/runs/52177025367

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_net-next/commits/34b9f758ec=
75
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1254930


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
